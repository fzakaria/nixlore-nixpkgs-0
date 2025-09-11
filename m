From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] cmake: setup-hook.sh: take cmakeEntries and prioritise JSON file
Date: Thu, 11 Sep 2025 11:25:58 +0000
Message-ID: <442017.patch.2f1e987df5ba@nixpkgs.nixlore.dev>
In-Reply-To: <442017@nixpkgs.nixlore.dev>
References: <442017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442017/commits/2f1e987df5ba1f96a36e511386ade09e1cd54d4e
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Take cmakeEntries for structureal -DKEY=VALUE specification.
  - Prepend default entries onto cmakeEntries
  - Take optional joinCMakeEntryFlags to pnepend
    cmakeEntries-constructed flags to cmakeFlags.
- Respect $NIX_ATTRS_JSON_FILE as the source of truth,
  while also take care of the cmakeEntries and cmakeFlags shell vars.
  - Provide Bash helper functions (including getters and setters)
    that simultaneously updates the JSON file and the shell variable.
  - Implement JSON processing with CMake scripts.
---
 doc/hooks/cmake.section.md                    | 111 ++++-
 doc/redirects.json                            |  18 +
 doc/release-notes/rl-2611.section.md          |  11 +
 .../cm/cmake/GenJSONCollectionRC.cmake        |  70 +++
 pkgs/by-name/cm/cmake/OperateJSONArray.cmake  | 112 +++++
 pkgs/by-name/cm/cmake/OperateJSONAttr.cmake   |  99 ++++
 pkgs/by-name/cm/cmake/package.nix             |   6 +-
 pkgs/by-name/cm/cmake/setup-hook.sh           | 422 +++++++++++++++++-
 8 files changed, 825 insertions(+), 24 deletions(-)
 create mode 100644 pkgs/by-name/cm/cmake/GenJSONCollectionRC.cmake
 create mode 100644 pkgs/by-name/cm/cmake/OperateJSONArray.cmake
 create mode 100644 pkgs/by-name/cm/cmake/OperateJSONAttr.cmake

diff --git a/doc/hooks/cmake.section.md b/doc/hooks/cmake.section.md
index afaa5b21bcf1..987eceb293d1 100644
--- a/doc/hooks/cmake.section.md
+++ b/doc/hooks/cmake.section.md
@@ -16,9 +16,18 @@ You can disable this hook’s behavior by setting `configurePhase` to a custom v
 
 ### CMake Exclusive Variables {#cmake-exclusive-variables}
 
+`cmakeEntries`
+
+: Attribute set and Bash associative array of CMake variable cache entries.
+Flags like `-D<key>=<value>` will be prepended to the CMake command-line arguments.
+One can specify its initial values via the `stdenv.mkDerivation` argument of the same name, given that `__structuredAttrs` is set to `true`.
+
+  We observe the canonical CMake boolean values (`ON` and `OFF`) and other canonicalisation during CMake's JSON reading.
+`sourceCMakeEntriesVar` canonicalise the `cmakeEntries` shell variable from the `stdenv.mkDerivation`'s `cmakeEntries` argument during `${prePhases[@]}` when `__structuredAttrs` is `true`.
+
 #### `cmakeFlags` {#cmake-flags}
 
-Controls the flags passed to `cmake setup` during configure phase.
+Extra flags to pass to `cmake setup` during configure phase.
 
 #### `cmakeBuildDir` {#cmake-build-dir}
 
@@ -59,3 +68,103 @@ it can be combined with `--exclude-regex` option.
 #### `ctestFlags` {#cmake-ctest-flags}
 
 Additional options passed to `ctest` together with `checkFlags`.
+
+## Bash helper functions provided by CMake {#cmake-bash-helpers}
+
+`$NIX_ATTRS_JSON_FILE` is the main source of truth for `cmakeEntries` and `cmakeFlags` when `__structuredAttrs = true`,
+allowing build tools to get the same CMake flags information as `cmakeConfigurePhase` does.
+`cmake`'s hooks provide specilised getters and setters that works with both the JSON file and the shell variables.
+
+Some other Bash helper functions facilitate string conversion and canonicalisation.
+
+### `cmakeEntries` getters {#cmake-bash-helpers-cmakeEntries-getters}
+
+`concatCMakeEntryFlagsTo FLAGS_ARRAY_VARNAME [CMAKE_ENTRIES_VARNAME]`
+
+: Take the variable names of the flags array and CMake entries associative array, and append the flags array with `-D<key>=<value>` flags constructed with the provided CMake entries.
+
+`getCMakeEntry KEY [DEFAULT]`
+
+: Get the canonicalised `cmakeEntries` value for key `KEY`.
+
+  When not found, fall back to the optional `DEFAULT` or throw error.
+
+  Throw error if unexpected JSON type encountered.
+
+`getCMakeEntryJSON KEY [DEFAULT]`
+
+: `getCMakeEntry` but return raw JSON.
+
+  Require `__structuredAttrs = true`.
+
+`sourceCMakeEntriesVar`
+
+: Read `cmakeEntries` values from the JSON file and reset the Bash associative array accordingly.
+
+### `cmakeEntries` setters {#cmake-bash-helpers-cmakeEntries-setters}
+
+`<prepend,append>CMakeEntry<JSON,Bool,String> KEY VALUE`
+
+: Set the `cmakeEntries` value for a specific `KEY`.
+
+  The `prepend`/`append` prefix controls whether the setter overrides an existing value, while the `JSON`/`Bool`/`String` suffix corresponds to the input `VALUE` type.
+
+  `<prepend,append>CMakeEntryJSON` throw error if unexpected JSON type encountered.
+
+`removeCMakeEntry KEY`
+
+: Remove `KEY` from `cmakeEntries`.
+
+### `cmakeFlags` getters {#cmake-bash-helpers-cmakeFlags-getters}
+
+`sourceCMakeFlagsVar`
+
+: Read `cmakeFlags` values from the JSON file and reset the Bash array accordingly.
+
+### `cmakeFlags` setters {#cmake-bash-helpers-cmakeFlags-setters}
+
+`<prepend/append>CmakeFlags [FLAG1 ...]`
+
+: Prepend/append to `cmakeFlags`.
+
+`removeCMakeFlag PATTERN`
+
+: Remove all flags equal to `PATTERN` from `cmakeFlags`.
+
+  Require `__structuredAttrs = true`.
+
+`removeMatchedCMakeFlag PATTERN`
+
+: Remove each flag, (part of) which is matched by the regular expression `PATTERN`, from `cmakeFlags`.
+
+  Require `__structuredAttrs = true`.
+
+`setCMakeFlagsFromVar`
+
+: Set `cmakeFlags` from the shell variable.
+
+### String conversion helpers {#cmake-bash-helpers-conversion}
+
+`cmakeValueFromJSON INPUT_JSON`
+
+: Take a JSON expression `INPUT_JSON` and convert it to a value for `-DKEY=VALUE`.
+
+  Throw error if unexpected JSON type encountered.
+
+`canonicaliseCMakeBool BOOL_STRING`
+
+: Take any supported CMake boolean value and prints either `ON` or `OFF`.
+
+  Throw error if the input value is not supported.
+
+`cmakeBoolToJSON BOOL_STRING`
+
+: Take a CMake boolean value and return a json boolean.
+
+`cmakeStringToJSON INPUT_STRING`
+
+: Escape/encode a string to JSON.
+
+`cmakeGetJSONType INPUT_JSON`
+
+: Take a JSON expression and print its type.
diff --git a/doc/redirects.json b/doc/redirects.json
index 23197cbdaee7..33d7e6a98f56 100644
--- a/doc/redirects.json
+++ b/doc/redirects.json
@@ -11,6 +11,24 @@
   "chap-toolchains": [
     "index.html#chap-toolchains"
   ],
+  "cmake-bash-helpers": [
+    "index.html#cmake-bash-helpers"
+  ],
+  "cmake-bash-helpers-cmakeEntries-getters": [
+    "index.html#cmake-bash-helpers-cmakeEntries-getters"
+  ],
+  "cmake-bash-helpers-cmakeEntries-setters": [
+    "index.html#cmake-bash-helpers-cmakeEntries-setters"
+  ],
+  "cmake-bash-helpers-cmakeFlags-getters": [
+    "index.html#cmake-bash-helpers-cmakeFlags-getters"
+  ],
+  "cmake-bash-helpers-cmakeFlags-setters": [
+    "index.html#cmake-bash-helpers-cmakeFlags-setters"
+  ],
+  "cmake-bash-helpers-conversion": [
+    "index.html#cmake-bash-helpers-conversion"
+  ],
   "cmake-ctest": [
     "index.html#cmake-ctest"
   ],
diff --git a/doc/release-notes/rl-2611.section.md b/doc/release-notes/rl-2611.section.md
index 5bfa21291139..4d01625206f0 100644
--- a/doc/release-notes/rl-2611.section.md
+++ b/doc/release-notes/rl-2611.section.md
@@ -21,6 +21,17 @@
   NEWS can be viewed from Emacs by typing `C-h n`, or by clicking `Help->Emacs News` from the menu bar.
   It can also be browsed [online](https://cgit.git.savannah.gnu.org/cgit/emacs.git/tree/etc/NEWS?h=emacs-31).
 
+- `cmake`'s setup hook now takes `cmakeEntries` for structured CMake cache entry access (previously through `cmakeFlags` and `-DKEY=VALUE`).
+  The Nixpkgs-provided default CMake entry values are now prepended to `cmakeEntries`.
+
+  `cmakeConfigurePhase` used to prepend default flags to `cmakeFlags`.
+  With `cmakeEntries`, an optional attribute `joinCMakeFlags` decides whether or not to prepend the constructed flags to `cmakeFlags`.
+  `joinCMakeFlags` is not set by default, which makes such behaviour backward-incompatible.
+  Packages that depends on the joint `cmakeFlags` after the main `cmakeConfigurePhase` should set `joinCMakeFlags = true`.
+
+- `cmake`'s setup hook now treats `$NIX_ATTRS_JSON_FILE` as the source of truth for both `cmakeEntries` and `cmakeFlags` upon `__structuredAttrs = true`,
+  providing helper commands to operate both the JSON file and the shell variables simultaneously.
+
 - `sing-box` now supports NaïveProxy outbounds.
 
 ## Backward Incompatibilities {#sec-nixpkgs-release-26.11-incompatibilities}
diff --git a/pkgs/by-name/cm/cmake/GenJSONCollectionRC.cmake b/pkgs/by-name/cm/cmake/GenJSONCollectionRC.cmake
new file mode 100644
index 000000000000..eef7254dbaa9
--- /dev/null
+++ b/pkgs/by-name/cm/cmake/GenJSONCollectionRC.cmake
@@ -0,0 +1,70 @@
+if(NOT ATTRIBUTE_NAME)
+  set(ATTRIBUTE_NAME "cmakeEntries")
+endif()
+
+if (NOT VARIABLE_NAME)
+  set(VARIABLE_NAME "${ATTRIBUTE_NAME}")
+endif()
+
+message(DEBUG "Adding members of ${ATTRIBUTE_NAME} from \$NIX_ATTRS_JSON_FILE to Bash array ${VARIABLE_NAME}")
+
+if(NOT ATTRS_JSON_FILE)
+  set(ATTRS_JSON_FILE $ENV{NIX_ATTRS_JSON_FILE})
+endif()
+
+if (NOT CMAKE_ENTRIES_OBJECT_STRING) # For testing
+  file(READ "${ATTRS_JSON_FILE}" ATTRS_JSON_STRING)
+  string(JSON CMAKE_ENTRIES_OBJECT_STRING ERROR_VARIABLE ERROR_VAR GET_RAW "${ATTRS_JSON_STRING}" ${ATTRIBUTE_NAME})
+  unset(ATTRS_JSON_STRING)
+endif()
+
+if (NOT CMAKE_ENTRIES_OBJECT_STRING)
+  message(DEBUG "GenJSONCollectionRC: Attribute ${ATTRIBUTE_NAME} not defined. Doing nothing.")
+  cmake_language(EXIT 0)
+endif()
+
+set(UNEXPECTED_TYPES NULL ARRAY OBJECT)
+
+string(JSON CMAKE_ENTRIES_LENGTH LENGTH "${CMAKE_ENTRIES_OBJECT_STRING}")
+
+if (CMAKE_ENTRIES_LENGTH EQUAL 0)
+  message(DEBUG "GenJSONCollectionRC: Attribute ${ATTRIBUTE_NAME} is empty. Doing nothing.")
+  cmake_language(EXIT 0)
+endif()
+
+math(EXPR CMAKE_ENTRIES_LENGTH_M1 "${CMAKE_ENTRIES_LENGTH} - 1")
+
+if (NOT OUTPUT_SCRIPT_NAME) # For testing
+  set(OUTPUT_SCRIPT_NAME "/dev/stdout")
+  if(NOT OUTPUT_SCRIPT_NAME MATCHES "^/")
+    file(REMOVE "${OUTPUT_SCRIPT_NAME}")
+  endif()
+endif()
+
+set(DECLARE_PREFIX_ENTRY_VALUE "declare -x _cmake_entry_value=")
+string(LENGTH "${DECLARE_PREFIX_ENTRY_VALUE}" DECLARE_PREFIX_ENTRY_VALUE_LENGTH)
+
+foreach(IDX RANGE "${CMAKE_ENTRIES_LENGTH_M1}")
+  string(JSON CMAKE_ENTRY_NAME MEMBER "${CMAKE_ENTRIES_OBJECT_STRING}" "${IDX}")
+  string(JSON CMAKE_ENTRY_TYPE TYPE "${CMAKE_ENTRIES_OBJECT_STRING}" "${CMAKE_ENTRY_NAME}")
+  if (IGNORE_NULL AND CMAKE_ENTRY_TYPE STREQUAL "NULL")
+    continue()
+  endif()
+  list(FIND UNEXPECTED_TYPES ${CMAKE_ENTRY_TYPE} UNEXPECTED_TYPE_FOUND)
+  if (NOT UNEXPECTED_TYPE_FOUND STREQUAL "-1")
+    message(FATAL_ERROR "GenJSONCollectionRC: Unexpected value type ${CMAKE_ENTRY_TYPE} for ${ATTRIBUTE_NAME}.${CMAKE_ENTRY_NAME}")
+  endif()
+  string(JSON CMAKE_ENTRY_VALUE GET "${CMAKE_ENTRIES_OBJECT_STRING}" "${CMAKE_ENTRY_NAME}")
+  set(ENV{_cmake_entry_value} "${CMAKE_ENTRY_VALUE}")
+  execute_process(
+    COMMAND bash -c "declare -p _cmake_entry_value"
+    OUTPUT_VARIABLE CMAKE_ENTRY_VALUE_DECLARE_STRING
+    COMMAND_ERROR_IS_FATAL ANY
+  )
+  unset($ENV{_cmake_entry_value})
+  string(SUBSTRING "${CMAKE_ENTRY_VALUE_DECLARE_STRING}" "${DECLARE_PREFIX_ENTRY_VALUE_LENGTH}" -1 CMAKE_ENTRY_VALUE_ESCAPED)
+  file(APPEND "${OUTPUT_SCRIPT_NAME}" "${VARIABLE_NAME}[${CMAKE_ENTRY_NAME}]=${CMAKE_ENTRY_VALUE_ESCAPED}")
+endforeach()
+
+unset(CMAKE_ENTRY_VALUE)
+unset(CMAKE_ENTRIES_OBJECT_STRING)
diff --git a/pkgs/by-name/cm/cmake/OperateJSONArray.cmake b/pkgs/by-name/cm/cmake/OperateJSONArray.cmake
new file mode 100644
index 000000000000..5e219bf0cd6b
--- /dev/null
+++ b/pkgs/by-name/cm/cmake/OperateJSONArray.cmake
@@ -0,0 +1,112 @@
+function(join_list_string_inners LEFT RIGHT OUTPUT)
+  if (LEFT STREQUAL "")
+    set(${OUTPUT} "${RIGHT}" PARENT_SCOPE)
+  elseif (RIGHT STREQUAL "")
+    set(${OUTPUT} "${LEFT}" PARENT_SCOPE)
+  else()
+    set(${OUTPUT} "${LEFT},${RIGHT}" PARENT_SCOPE)
+  endif()
+endfunction()
+
+function(_encode_json_string INPUT_STRING OUTPUT)
+  string(JSON OUTPUT_JSON STRING_ENCODE "${INPUT_STRING}")
+  set(${OUTPUT} "${OUTPUT_JSON}" PARENT_SCOPE)
+endfunction()
+
+string(TOUPPER "${OPERATION}" OPERATION)
+
+if (NOT DEFINED ATTRIBUTE_NAME OR ATTRIBUTE_NAME STREQUAL "")
+  message(FATAL_ERROR "OperateJSONArray: Expect non-empty ATTRIBUTE_NAME")
+endif()
+
+if (NOT DEFINED IGNORE_NULL)
+  set(IGNORE_NULL true)
+endif()
+
+if (NOT DEFINED ENCODE_NEW_ELEMENTS)
+  set(ENCODE_NEW_ELEMENTS true)
+endif()
+
+file(READ $ENV{NIX_ATTRS_JSON_FILE} ATTRS_JSON_STRING)
+string(JSON JSON_LIST_STRING ERROR_VARIABLE ERROR_VAR GET_RAW "${ATTRS_JSON_STRING}" ${ATTRIBUTE_NAME})
+
+if (NOT ERROR_VAR STREQUAL "")
+  set(JSON_LIST_STRING "[]")
+else()
+  string(JSON JSON_LIST_TYPE "${JSON_LIST_STRING}")
+  if (JSON_LIST_TYPE STREQUAL "NULL")
+    set(JSON_LIST_STRING "[]")
+  elseif(NOT JSON_LIST_TYPE STREQUAL "ARRAY")
+    message(FATAL_ERROR "OperateJSONArray: Unexpected ${ATTRIBUTE_NAME} JSON type ${JSON_LIST_TYPE}.")
+  endif()
+endif()
+string(STRIP "${JSON_LIST_STRING}" JSON_LIST_STRING)
+
+string(JSON CURRENT_LENGTH LENGTH "${JSON_LIST_STRING}")
+math(EXPR CURRENT_LENGTH_M1 "${CURRENT_LENGTH} - 1")
+
+string(LENGTH "${JSON_LIST_STRING}" JSON_LIST_STRING_LENGTH)
+
+if (OPERATION STREQUAL "PREPEND" OR OPERATION STREQUAL "APPEND")
+
+  if (NOT DEFINED NEW_ELEMENTS)
+    message(FATAL_ERROR "OperateJSONArray: Operation PREPEND and APPEND requires variable NEW_ELEMENTS")
+  endif()
+
+  if (ENCODE_NEW_ELEMENTS)
+    list(TRANSFORM NEW_ELEMENTS APPLY _encode_json_string)
+  endif()
+  list(JOIN NEW_ELEMENTS "," NEW_ELEMENTS_JOINED)
+
+  math(EXPR JSON_LIST_STRING_INNER_LENGTH "${JSON_LIST_STRING_LENGTH} - 2")
+  string(SUBSTRING "${JSON_LIST_STRING}" 1 "${JSON_LIST_STRING_INNER_LENGTH}" JSON_LIST_STRING_INNER)
+  unset(JSON_LIST_STRING_INNER_LENGTH)
+  string(STRIP "${JSON_LIST_STRING_INNER}" JSON_LIST_STRING_INNER)
+
+  if (OPERATION STREQUAL "APPEND")
+    join_list_string_inners("${JSON_LIST_STRING_INNER}" "${NEW_ELEMENTS_JOINED}" JSON_LIST_STRING_INNER)
+  else()
+    join_list_string_inners("${NEW_ELEMENTS_JOINED}" "${JSON_LIST_STRING_INNER}" JSON_LIST_STRING_INNER)
+  endif()
+  set(JSON_LIST_STRING "[${JSON_LIST_STRING_INNER}]")
+  unset(JSON_LIST_STRING_INNER)
+
+elseif(OPERATION MATCHES "^REMOVE_")
+
+  if (NOT DEFINED PATTERN)
+    message(FATAL_ERROR "OperateJSONArray: Operation REMOVE_* requires variable PATTERN")
+  endif()
+
+  if ("${CURRENT_LENGTH}" EQUAL 0)
+    message(debug "OperateJSONArray: ${OPERATION}: ${ATTRIBUTE_NAME} has 0 element, doing nothing.")
+  else()
+
+    if (OPERATION STREQUAL "REMOVE_EQUAL")
+      set(_KEYWORD "STREQUAL")
+    elseif (OPERATION STREQUAL "REMOVE_MATCH")
+      set(_KEYWORD "MATCHES")
+    else()
+      message(FATAL_ERROR "OperateJSONArray: Unsupported operation ${OPERATION}")
+    endif()
+
+    foreach(IDX RANGE "${CURRENT_LENGTH_M1}" 0 -1)
+      if (IGNORE_NULL)
+        string(JSON ELEMENT_TYPE TYPE "${JSON_LIST_STRING}" "${IDX}")
+        if (ELEMENT_TYPE STREQUAL NULL)
+          continue()
+        endif()
+      endif()
+      string(JSON ELEMENT GET "${JSON_LIST_STRING}" "${IDX}")
+      if (ELEMENT ${_KEYWORD} "${PATTERN}")
+        string(JSON JSON_LIST_STRING REMOVE "${JSON_LIST_STRING}" "${IDX}")
+      endif()
+    endforeach()
+
+  endif()
+
+else()
+  message(FATAL_ERROR "OperateJSONArray: Unsupported operation ${OPERATION}")
+endif()
+
+string(JSON ATTRS_JSON_STRING SET "${ATTRS_JSON_STRING}" ${ATTRIBUTE_NAME} "${JSON_LIST_STRING}")
+file(WRITE $ENV{NIX_ATTRS_JSON_FILE} "${ATTRS_JSON_STRING}")
diff --git a/pkgs/by-name/cm/cmake/OperateJSONAttr.cmake b/pkgs/by-name/cm/cmake/OperateJSONAttr.cmake
new file mode 100644
index 000000000000..5009ad5cdb6d
--- /dev/null
+++ b/pkgs/by-name/cm/cmake/OperateJSONAttr.cmake
@@ -0,0 +1,99 @@
+set(UNEXPECTED_TYPES NULL ARRAY OBJECT)
+
+function(check_type MEMBER_TYPE DESCRIPTION ERROR_VARIABLE)
+  list(FIND UNEXPECTED_TYPES "${MEMBER_TYPE}" UNEXPECTED_TYPE_FOUND)
+  if(NOT UNEXPECTED_TYPE_FOUND STREQUAL "-1")
+    set(MSG "OperateJSONAttr: Unexpected value type ${MEMBER_TYPE} for ${DESCRIPTION}")
+    if(ERROR_VARIABLE STREQUAL "")
+      message(FATAL_ERROR "$MSG")
+    endif()
+    set("${ERROR_VARIABLE}" "${MSG}" PARENT_SCOPE)
+  else()
+    set("${ERROR_VARIABLE}" "" PARENT_SCOPE)
+  endif()
+endfunction()
+
+if(NOT DEFINED KEYWORD OR KEYWORD STREQUAL "")
+  message(FATAL_ERROR "OperateJSONAttr: Expect non-empty KEYWORD")
+endif()
+string(TOUPPER "${KEYWORD}" KEYWORD)
+
+if(NOT DEFINED KEY)
+  message(FATAL_ERROR "OperateJSONAttr: Expect KEY")
+endif()
+set(TAIL_ARGS ${PREKEY} "${KEY}")
+
+if(DEFINED DEFAULT_STRING)
+  set(OBJECT_STRING "${DEFAULT_STRING}")
+endif()
+
+if(KEYWORD STREQUAL "SET")
+  if(NOT DEFINED INPUT_JSON OR INPUT_JSON STREQUAL "")
+    message(FATAL_ERROR "OperateJSONAttr: Expect non-empty INPUT_JSON for keyword ${KEYWORD}")
+  endif()
+  list(APPEND TAIL_ARGS "${INPUT_JSON}")
+endif()
+
+set(SKIP_ACTION false)
+
+file(READ $ENV{NIX_ATTRS_JSON_FILE} ATTRS_JSON_STRING)
+
+string(JOIN "." LITERAL_KEYS ${PREKEY} "${KEY}")
+
+if(KEYWORD MATCHES "^(GET|SET)" AND NOT PREKEY STREQUAL "")
+  if(KEYWORD STREQUAL "SET")
+    string(JSON MEMBER_TYPE TYPE "${INPUT_JSON}")
+    check_type("${MEMBER_TYPE}" "INPUT_JSON" "")
+    if(DEFINED DONT_OVERRIDE)
+      string(JSON EXISTING_VALUE ERROR_VARIABLE ERROR_VAR GET "${ATTRS_JSON_STRING}" ${PREKEY} "${KEY}")
+      if (ERROR_VAR STREQUAL "")
+        message(DEBUG "OperateJSONAttr: Member ${LITERAL_KEYS} already exists and DONT_OVERRIDE=${DONT_OVERRIDE}, skipping writing.")
+        string(JSON MEMBER_TYPE TYPE "${EXISTING_VALUE}")
+        check_type("${MEMBER_TYPE}" "existing ${LITERAL_KEYS} value ${EXISTING_VALUE}" "")
+        cmake_language(EXIT 0)
+      endif()
+    endif()
+  else()
+    if(DEFINED DEFAULT_STRING)
+      string(JSON MEMBER_TYPE ERROR_VARIABLE ERROR_VAR TYPE "${ATTRS_JSON_STRING}" ${TAIL_ARGS})
+      if(NOT ERROR_VAR STREQUAL "")
+        message(DEBUG "OperateJSONAttr: TYPE ${LITERAL_KEYS} for ${KEYWORD} failed, falling back to default ${DEFAULT_STRING}. Error message: ${ERROR_VAR}")
+        set(SKIP_ACTION true)
+      else()
+        check_type("${MEMBER_TYPE}" "${LITERAL_KEYS}" ERROR_VAR)
+        if(NOT ERROR_VAR STREQUAL "")
+          message(WARNING "${ERROR_VAR}, falling back to default ${DEFAULT_STRING}.")
+          set(SKIP_ACTION true)
+        endif()
+      endif()
+    else()
+      string(JSON MEMBER_TYPE TYPE "${ATTRS_JSON_STRING}" ${TAIL_ARGS})
+      check_type("${MEMBER_TYPE}" "${LITERAL_KEYS}" "")
+    endif()
+  endif()
+endif()
+
+if(KEYWORD STREQUAL "SET" AND DONT_OVERRIDE)
+  string(JSON EXISTING_VALUE ERROR_VARIABLE ERROR_VAR GET "${ATTRS_JSON_STRING}" ${PREKEY} "${KEY}")
+  if (ERROR_VAR STREQUAL "")
+    message(DEBUG "OperateJSONAttr: Member ${LITERAL_KEYS} exists for un")
+    cmake_language(EXIT 0)
+  endif()
+endif()
+
+if(NOT SKIP_ACTION)
+  if(DEFINED DEFAULT_STRING)
+    string(JSON OBJECT_STRING ERROR_VARIABLE ERROR_VAR ${KEYWORD} "${ATTRS_JSON_STRING}" ${TAIL_ARGS})
+    if(NOT ERROR_VAR STREQUAL "")
+      message(DEBUG "OperateJSONAttr: ${KEYWORD} ${LITERAL_KEYS} failed, falling back to default ${DEFAULT_STRING}. Error message: ${ERROR_VAR}")
+    endif()
+  else()
+    string(JSON OBJECT_STRING ${KEYWORD} "${ATTRS_JSON_STRING}" ${TAIL_ARGS})
+  endif()
+endif()
+
+if(KEYWORD MATCHES "^(REMOVE|SET)")
+  file(WRITE $ENV{NIX_ATTRS_JSON_FILE} "${OBJECT_STRING}")
+else()
+  file(APPEND /dev/stdout "${OBJECT_STRING}")
+endif()
diff --git a/pkgs/by-name/cm/cmake/package.nix b/pkgs/by-name/cm/cmake/package.nix
index 94a68528777c..b81c01849773 100644
--- a/pkgs/by-name/cm/cmake/package.nix
+++ b/pkgs/by-name/cm/cmake/package.nix
@@ -97,7 +97,11 @@ stdenv.mkDerivation (finalAttrs: {
   setOutputFlags = false;
 
   setupHooks = [
-    ./setup-hook.sh
+    (buildPackages.replaceVars ./setup-hook.sh {
+      GenJSONCollectionRC = "${./GenJSONCollectionRC.cmake}";
+      OperateJSONArray = "${./OperateJSONArray.cmake}";
+      OperateJSONAttr = "${./OperateJSONAttr.cmake}";
+    })
     ./check-pc-files-hook.sh
   ];
 
diff --git a/pkgs/by-name/cm/cmake/setup-hook.sh b/pkgs/by-name/cm/cmake/setup-hook.sh
index 5bb89d85f1a3..b0dc4a75010c 100755
--- a/pkgs/by-name/cm/cmake/setup-hook.sh
+++ b/pkgs/by-name/cm/cmake/setup-hook.sh
@@ -24,7 +24,379 @@ parseShareDocName() {
     echo "$shareDocName"
 }
 
+declare -gA cmakeEntries
+
+cmakeValueFromJSON() {
+    cmake -DINPUT_JSON="$1" -P /dev/stdin <<END_OF_CMAKE_SCRIPT
+set(UNEXPECTED_TYPES NULL ARRAY OBJECT)
+string(JSON VALUE_TYPE TYPE "\${INPUT_JSON}")
+list(FIND UNEXPECTED_TYPES "\${VALUE_TYPE}" UNEXPECTED_TYPE_FOUND)
+if (NOT UNEXPECTED_TYPE_FOUND STREQUAL "-1")
+  message(FATAL_ERROR "cmakeValueFromJSON: Unexpected value type \${VALUE_TYPE} for INPUT_JSON \${INPUT_JSON}")
+endif()
+string(JSON OUTPUT_STRING GET "\${INPUT_JSON}")
+file(APPEND /dev/stdout "\${OUTPUT_STRING}")
+END_OF_CMAKE_SCRIPT
+}
+
+canonicaliseCMakeBool() {
+    cmake -DINPUT_STRING="$1" -P /dev/stdin <<END_OF_CMAKE_SCRIPT
+if (INPUT_STRING)
+  set(RESULT_BY_VARIABLE true)
+else()
+  set(RESULT_BY_VARIABLE false)
+endif()
+if ("\${INPUT_STRING}")
+  set(RESULT_BY_STRING true)
+else()
+  set(RESULT_BY_STRING false)
+endif()
+if (NOT RESULT_BY_VARIABLE STREQUAL "\${RESULT_BY_STRING}")
+  message(INFO "INPUT_STRING is begin\${INPUT_STRING}end")
+  message(INFO "RESULT_BY_VARIABLE is \${RESULT_BY_VARIABLE}")
+  message(INFO "RESULT_BY_STRING is \${RESULT_BY_STRING}")
+  message(FATAL_ERROR "canonicaliseCMakeBool: ${name-cmake/setup-hook.sh}: VALUE is neither a CMake true constant nor a CMake false constant.")
+endif()
+string(JSON OUTPUT_STRING GET "\${RESULT_BY_VARIABLE}")
+file(APPEND /dev/stdout "\${OUTPUT_STRING}")
+END_OF_CMAKE_SCRIPT
+}
+
+cmakeBoolToJSON() {
+    local canonicalBool
+    canonicalBool="$(canonicaliseCMakeBool "$1")"
+    if [[ "$canonicalBool" = "ON" ]]; then
+        echo true
+    else
+        echo false
+    fi
+}
+
+cmakeStringToJSON() {
+    cmake -DINPUT_STRING="$1" -P /dev/stdin <<END_OF_CMAKE_SCRIPT
+string(JSON OUTPUT_STRING STRING_ENCODE "\${INPUT_STRING}")
+file(APPEND /dev/stdout "\${OUTPUT_STRING}")
+END_OF_CMAKE_SCRIPT
+}
+
+cmakeGetJSONType() {
+    cmake -DINPUT_JSON="$1" -P /dev/stdin <<END_OF_CMAKE_SCRIPT
+string(JSON OUTPUT_STRING TYPE "\${INPUT_JSON}")
+file(APPEND /dev/stdout "\${OUTPUT_STRING}")
+END_OF_CMAKE_SCRIPT
+}
+
+getCMakeEntryWith() {
+    if (("$#" < 1)); then
+        echo "ERROR: ${name-cmake/setup-hook.sh}: getCMakeEntryWith requires argument KEY." >&2
+        return 1
+    fi
+    local key=$1
+    local keyword="${2:-GET}"
+    keyword="${keyword^^}"
+    local has_default=
+    local -a extraFlags=()
+    if (("$#" >= 3)); then
+        has_default=1
+        local default=$3
+        extraFlags+=("-DDEFAULT_STRING=$default")
+    fi
+    if [[ "$keyword" == "REMOVE" ]]; then
+        unset cmakeEntries[$key]
+    fi
+    if [[ -n "${__structuredAttrs-}" ]]; then
+        cmake -DPREKEY=cmakeEntries -DKEY="$key" -DKEYWORD="$keyword" "${extraFlags[@]}" -P @OperateJSONAttr@
+    elif [[ "$keyword" == "REMOVE" ]]; then
+        return
+    elif [[ -n "$has_default" ]]; then
+        echo "${cmakeEntries[$key]-$default}"
+    else
+        echo "${cmakeEntries[$key]}"
+    fi
+}
+
+getCMakeEntry() {
+    if (("$#" < 1)); then
+        echo "ERROR: ${name-cmake/setup-hook.sh}: getCMakeEntry requires argument KEY." >&2
+        return 1
+    fi
+    local key="$1"
+    shift
+    getCMakeEntryWith "$key" GET "$@"
+}
+
+getCMakeEntryJSON() {
+    if [[ -z "${__structuredAttrs-}" ]]; then
+        echo "ERROR: ${name-cmake/setup-hook.sh}: getCMakeEntryJSON requires __structuredAttrs = true" >&2
+        return 1
+    fi
+    if (("$#" < 1)); then
+        echo "ERROR: ${name-cmake/setup-hook.sh}: getCMakeEntryJSON requires argument KEY." >&2
+        return 1
+    fi
+    local key="$1"
+    shift
+    getCMakeEntryWith "$key" GET_RAW "$@"
+}
+
+removeCMakeEntry() {
+    if (("$#" < 1)); then
+        echo "ERROR: ${name-cmake/setup-hook.sh}: removeCMakeEntry requires argument KEY." >&2
+        return 1
+    fi
+    local key="$1"
+    getCMakeEntryWith "$key" REMOVE
+}
+
+setCMakeEntryJSON() {
+    if (("$#" < 2)); then
+        echo "ERROR: ${name-cmake/setup-hook.sh}: setCMakeEntryJSON requires arguments KEY VALUE." >&2
+        return 1
+    fi
+    local key=$1
+    local input_json=$2
+    local dont_override="${3-}"
+
+    if [[ -n "${__structuredAttrs-}" ]]; then
+        cmake \
+            -DPREKEY=cmakeEntries \
+            -DKEY="$key" \
+            -DKEYWORD=SET \
+            -DINPUT_JSON="$input_json" \
+            -DDONT_OVERRIDE="$dont_override" \
+            -P @OperateJSONAttr@
+    fi
+
+    if [[ "$(cmakeBoolToJSON "$dont_override")" == true ]] && [[ -v cmakeEntries[$key] ]]; then
+        return
+    fi
+
+    local value_type
+    vaule_type="$(cmakeGetJSONType "$input_json")"
+    case "$value_type" in
+        NULL|ARRAY|OBJECT)
+            echo "ERROR: ${name-cmake/setup-hook.sh}: setCMakeEntryBool: unexpected value type $value_type for INPUT_JSON $input_json" >&2
+            ;;
+    esac
+
+    local val_canonical
+    val_canonical="$(cmakeValueFromJSON "$input_json")"
+    cmakeEntries[$key]=$val_canonical
+}
+
+setCMakeEntryBool() {
+    if (("$#" < 2)); then
+        echo "ERROR: ${name-cmake/setup-hook.sh}: setCMakeEntryBool requires arguments KEY VALUE." >&2
+        return 1
+    fi
+    local key=$1
+    local bool_string=$2
+    local dont_override="${3-}"
+
+    local bool_json
+    bool_json="$(cmakeBoolToJSON "$bool_string")"
+    setCMakeEntryJSON "$key" "$bool_json" "$dont_override"
+}
+
+setCMakeEntryString() {
+    if (("$#" < 2)); then
+        echo "ERROR: ${name-cmake/setup-hook.sh}: setCMakeEntryString requires arguments KEY VALUE." >&2
+        return 1
+    fi
+    local key=$1
+    local input_string=$2
+    local dont_override="${3-}"
+
+    local string_json
+    string_json="$(cmakeStringToJSON "$input_string")"
+
+    setCMakeEntryJSON "$key" "$string_json" "$dont_override"
+}
+
+# Define the prepend/append setters
+
+_prefix_CMakeEntry_type_() {
+    if (("$#" < 2)); then
+        echo "ERROR: ${name-cmake/setup-hook.sh}: prependCMakeEntry_type_ requires arguments KEY VALUE." >&2
+        return 1
+    fi
+    setCMakeEntry_type_ "$1" "$2" _dont_override_
+}
+
+for _type in Bool JSON String; do
+    local original_definition new_definition
+    original_definition="$(declare -f _prefix_CMakeEntry_type_)"
+    new_definition=$original_definition
+    new_definition="${new_definition//_prefix_/prepend}"
+    new_definition="${new_definition//_type_/$_type}"
+    new_definition="${new_definition//_dont_override_/true}"
+    eval "$new_definition"
+    new_definition=$original_definition
+    new_definition="${new_definition//_prefix_/append}"
+    new_definition="${new_definition//_type_/$_type}"
+    new_definition="${new_definition//_dont_override_/false}"
+    eval "$new_definition"
+done
+
+unset -f _prefix_CMakeEntry_type_
+
+sourceCMakeEntriesVar() {
+    if [[ -z "${__structuredAttrs-}" ]]; then
+        return 0
+    fi
+    # `cmake.setupHooks` get source when building `cmake` itself, where the `cmake` command is unavailable.
+    if ! command -v cmake; then
+        echo "WARNING: ${name-cmake/setup-hook.sh}: sourceCMakeEntriesVar requires cmake, doing nothing." >&2
+        return 0
+    fi
+    cmakeEntries=()
+    local commandsToSource=""
+    commandsToSource="$(cmake -DATTRIBUTE_NAME=cmakeEntries -P @GenJSONCollectionRC@)"
+    source /dev/stdin <<< "$commandsToSource"
+}
+
+if [[ -n "${__structuredAttrs-}" ]]; then
+    appendToVar prePhases sourceCMakeEntriesVar
+fi
+
+concatCMakeEntryFlagsTo() {
+    if [[ "$1" != flagsArray ]]; then
+        local -n flagsArray="$1"
+    fi
+    if (("$#" >= 2)); then
+        if [[ "$2" != cmakeEntries ]]; then
+            local -n cmakeEntries="$2"
+        fi
+    else
+        if [[ -n "${__structuredAttrs-}" ]]; then
+            local -A cmakeEntries=()
+            sourceCMakeEntriesVar
+        fi
+    fi
+    local key
+    for key in "${!cmakeEntries[@]}"; do
+        flagsArray+=("-D$key=${cmakeEntries[$key]}")
+    done
+}
+
+sourceCMakeFlagsVar() {
+    # `cmake.setupHooks` get source when building `cmake` itself, where the `cmake` command is unavailable.
+    if ! command -v cmake; then
+        echo "WARNING: ${name-cmake/setup-hook.sh}: sourceCMakeFlagsVar requires cmake, doing nothing." >&2
+        return 0
+    fi
+
+    local useArray
+    if [[ -n "${__structuredAttrs-}" ]]; then
+        useArray=true
+    else
+        useArray=false
+    fi
+
+    # check if variable already exist and if it does then do extra checks
+    if type=$(declare -p cmakeFlags 2> /dev/null); then
+        case "${type#* }" in
+            -A*)
+                echo "ERROR: ${name-cmake/setup-hook.sh}: sourceCMakeFlagsVar: cmakeFlags is an associative array." >&2
+                return 1
+                ;;
+            -a*)
+                useArray=true
+                cmakeFlags=()
+                ;;
+            *)
+                useArray=false
+                cmakeFlags=""
+                ;;
+        esac
+    fi
+
+    if $useArray; then
+        local -n flagsArray=cmakeFlags
+    else
+        local flagsArray=()
+    fi
+
+    local commandsToSource=""
+    commandsToSource="$(cmake -DATTRIBUTE_NAME=cmakeFlags -DVARIABLE_NAME=flagsArray -DIGNORE_NULL=true -P @GenJSONCollectionRC@)"
+    source /dev/stdin <<< "$commandsToSource"
+
+    if ! $useArray; then
+        appendToVar cmakeFlags "${flagsArray[@]}"
+    fi
+}
+
+if [[ -n "${__structuredAttrs-}" ]]; then
+    appendToVar prePhases sourceCMakeFlagsVar
+fi
+
+setCMakeFlagsFromVar() {
+    if [[ -z "${__structuredAttrs-}" ]]; then
+        return
+    fi
+    # `cmake.setupHooks` get source when building `cmake` itself, where the `cmake` command is unavailable.
+    if ! command -v cmake; then
+        echo "WARNING: ${name-cmake/setup-hook.sh}: setCMakeFlagsFromVar requires cmake, doing nothing." >&2
+        return 0
+    fi
+    local flagsArray=()
+    concatTo flagsArray cmakeFlags
+    local escapedArray=()
+    local s
+    for s in "${flagsArray[@]}"; do
+        escapedArray+=("$(cmakeStringToJSON "$s")")
+    done
+    local json_value
+    json_value="[$(concatStringsSep "," escapedArray)]"
+    cmake -DPREKEY= -DKEY=cmakeFlags -DKEYWORD=SET -DINPUT_JSON="$json_value" -P @OperateJSONAttr@
+}
+
+appendToCMakeFlags() {
+    appendToVar cmakeFlags "$@"
+    if [[ -z "${__structuredAttrs-}" ]]; then
+        return
+    fi
+    cmake -DATTRIBUTE_NAME=cmakeFlags -DOPERATION=APPEND -DNEW_ELEMENTS="$(concatStringsSep ";" "$@")" -P @OperateJSONArray@
+}
+
+prependToCMakeFlags() {
+    prependToVar cmakeFlags "$@"
+    if [[ -z "${__structuredAttrs-}" ]]; then
+        return
+    fi
+    cmake -DATTRIBUTE_NAME=cmakeFlags -DOPERATION=PREPEND -DNEW_ELEMENTS="$(concatStringsSep ";" "$@")" -P @OperateJSONArray@
+}
+
+removeCMakeFlag() {
+    if [[ -z "${__structuredAttrs-}" ]]; then
+        echo "ERROR: ${name-cmake/setup-hook.sh}: removeCMakeFlag requires __structuredAttrs = true" >&2
+        return 1
+    fi
+    if (("$#" < 1)); then
+        echo "ERROR: ${name-cmake/setup-hook.sh}: removeCMakeFlag requires argument PATTERN." >&2
+        return 1
+    fi
+    cmake -DATTRIBUTE_NAME=cmakeFlags -DOPERATION=REMOVE_EQUAL -DPATTERN="$1" -P @OperateJSONArray@
+    sourceCMakeFlagsVar
+}
+
+removeMatchedCMakeFlag() {
+    if [[ -z "${__structuredAttrs-}" ]]; then
+        echo "ERROR: ${name-cmake/setup-hook.sh}: removeMatchedCMakeFlag requires __structuredAttrs = true" >&2
+        return 1
+    fi
+    if (("$#" < 1)); then
+        echo "ERROR: ${name-cmake/setup-hook.sh}: removeMatchedCMakeFlag requires argument PATTERN." >&2
+        return 1
+    fi
+    cmake -DATTRIBUTE_NAME=cmakeFlags -DOPERATION=REMOVE_MATCHED -DPATTERN="$1" -P @OperateJSONArray@
+    sourceCMakeFlagsVar
+}
+
 cmakeConfigurePhase() {
+    # For backward compatibility
+    setCMakeFlagsFromVar
+
     runHook preConfigure
 
     # default to CMake defaults if unset
@@ -44,7 +416,7 @@ cmakeConfigurePhase() {
     fi
 
     if [ -z "${dontAddPrefix-}" ]; then
-        prependToVar cmakeFlags "-DCMAKE_INSTALL_PREFIX=$prefix"
+        prependCMakeEntryString "CMAKE_INSTALL_PREFIX" "$prefix"
     fi
 
     # We should set the proper `CMAKE_SYSTEM_NAME`.
@@ -53,11 +425,11 @@ cmakeConfigurePhase() {
     # Unfortunately cmake seems to expect absolute paths for ar, ranlib, and
     # strip. Otherwise they are taken to be relative to the source root of the
     # package being built.
-    prependToVar cmakeFlags "-DCMAKE_CXX_COMPILER=$CXX"
-    prependToVar cmakeFlags "-DCMAKE_C_COMPILER=$CC"
-    prependToVar cmakeFlags "-DCMAKE_AR=$(command -v $AR)"
-    prependToVar cmakeFlags "-DCMAKE_RANLIB=$(command -v $RANLIB)"
-    prependToVar cmakeFlags "-DCMAKE_STRIP=$(command -v $STRIP)"
+    prependCMakeEntryString "CMAKE_CXX_COMPILER" "$CXX"
+    prependCMakeEntryString "CMAKE_C_COMPILER" "$CC"
+    prependCMakeEntryString "CMAKE_AR" "$(command -v $AR)"
+    prependCMakeEntryString "CMAKE_RANLIB" "$(command -v $RANLIB)"
+    prependCMakeEntryString "CMAKE_STRIP" "$(command -v $STRIP)"
 
     # This installs shared libraries with a fully-specified install
     # name. By default, cmake installs shared libraries with just the
@@ -66,7 +438,7 @@ cmakeConfigurePhase() {
     # libraries are in a system path or in the same directory as the
     # executable. This flag makes the shared library accessible from its
     # nix/store directory.
-    prependToVar cmakeFlags "-DCMAKE_INSTALL_NAME_DIR=${!outputLib}/lib"
+    prependCMakeEntryString "CMAKE_INSTALL_NAME_DIR" "${!outputLib}/lib"
 
     # The docdir flag needs to include PROJECT_NAME as per GNU guidelines,
     # try to extract it from CMakeLists.txt.
@@ -77,36 +449,42 @@ cmakeConfigurePhase() {
     # This ensures correct paths with multiple output derivations
     # It requires the project to use variables from GNUInstallDirs module
     # https://cmake.org/cmake/help/latest/module/GNUInstallDirs.html
-    prependToVar cmakeFlags "-DCMAKE_INSTALL_BINDIR=${!outputBin}/bin"
-    prependToVar cmakeFlags "-DCMAKE_INSTALL_SBINDIR=${!outputBin}/sbin"
-    prependToVar cmakeFlags "-DCMAKE_INSTALL_INCLUDEDIR=${!outputInclude}/include"
-    prependToVar cmakeFlags "-DCMAKE_INSTALL_MANDIR=${!outputMan}/share/man"
-    prependToVar cmakeFlags "-DCMAKE_INSTALL_INFODIR=${!outputInfo}/share/info"
-    prependToVar cmakeFlags "-DCMAKE_INSTALL_DOCDIR=${!outputDoc}/share/doc/${shareDocName}"
-    prependToVar cmakeFlags "-DCMAKE_INSTALL_LIBDIR=${!outputLib}/lib"
-    prependToVar cmakeFlags "-DCMAKE_INSTALL_LIBEXECDIR=${!outputLib}/libexec"
-    prependToVar cmakeFlags "-DCMAKE_INSTALL_LOCALEDIR=${!outputLib}/share/locale"
+    prependCMakeEntryString "CMAKE_INSTALL_BINDIR" "${!outputBin}/bin"
+    prependCMakeEntryString "CMAKE_INSTALL_SBINDIR" "${!outputBin}/sbin"
+    prependCMakeEntryString "CMAKE_INSTALL_INCLUDEDIR" "${!outputInclude}/include"
+    prependCMakeEntryString "CMAKE_INSTALL_MANDIR" "${!outputMan}/share/man"
+    prependCMakeEntryString "CMAKE_INSTALL_INFODIR" "${!outputInfo}/share/info"
+    prependCMakeEntryString "CMAKE_INSTALL_DOCDIR" "${!outputDoc}/share/doc/${shareDocName}"
+    prependCMakeEntryString "CMAKE_INSTALL_LIBDIR" "${!outputLib}/lib"
+    prependCMakeEntryString "CMAKE_INSTALL_LIBEXECDIR" "${!outputLib}/libexec"
+    prependCMakeEntryString "CMAKE_INSTALL_LOCALEDIR" "${!outputLib}/share/locale"
 
     # Don’t build tests when doCheck = false
     if [ -z "${doCheck-}" ]; then
-        prependToVar cmakeFlags "-DBUILD_TESTING=OFF"
+        prependCMakeEntryBool "BUILD_TESTING" "OFF"
     fi
 
     # Always build Release, to ensure optimisation flags
-    prependToVar cmakeFlags "-DCMAKE_BUILD_TYPE=${cmakeBuildType:-Release}"
+    prependCMakeEntryString "CMAKE_BUILD_TYPE" "${cmakeBuildType:-Release}"
 
     # Disable user package registry to avoid potential side effects
     # and unecessary attempts to access non-existent home folder
     # https://cmake.org/cmake/help/latest/manual/cmake-packages.7.html#disabling-the-package-registry
-    prependToVar cmakeFlags "-DCMAKE_EXPORT_NO_PACKAGE_REGISTRY=ON"
-    prependToVar cmakeFlags "-DCMAKE_FIND_USE_PACKAGE_REGISTRY=OFF"
-    prependToVar cmakeFlags "-DCMAKE_FIND_USE_SYSTEM_PACKAGE_REGISTRY=OFF"
+    prependCMakeEntryBool "CMAKE_EXPORT_NO_PACKAGE_REGISTRY" "ON"
+    prependCMakeEntryBool "CMAKE_FIND_USE_PACKAGE_REGISTRY" "OFF"
+    prependCMakeEntryBool "CMAKE_FIND_USE_SYSTEM_PACKAGE_REGISTRY" "OFF"
 
     if [ "${buildPhase-}" = ninjaBuildPhase ]; then
-        prependToVar cmakeFlags "-GNinja"
+        prependToCMakeFlags "-GNinja"
     fi
 
     local flagsArray=()
+    concatCMakeEntryFlagsTo flagsArray cmakeEntries
+
+    if [[ -n "${joinCMakeEntryFlags-}" ]]; then
+        prependToCMakeFlags "${flagsArray[@]}"
+    fi
+
     concatTo flagsArray cmakeFlags cmakeFlagsArray
 
     echoCmd 'cmake flags' "${flagsArray[@]}"
