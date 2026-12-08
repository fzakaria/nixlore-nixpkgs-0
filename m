From: "ReStranger" <restranger@disroot.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qt6.qtdeclarative: collect QML import paths from split prefixes
Date: Tue, 08 Dec 2026 01:51:35 +0000
Message-ID: <599047.patch.835c2f594134@nixpkgs.nixlore.dev>
In-Reply-To: <599047@nixpkgs.nixlore.dev>
References: <599047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599047/commits/835c2f594134f8782d13d6a987bc667248a184e1
X-GitHub-Login: ReStranger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: pi-coding-agent (gemini-4-hydrogen)
---
 ...qml-imports-from-additional-prefixes.patch | 75 +++++++++++++++++++
 .../qt-6/modules/qtdeclarative/default.nix    |  3 +
 2 files changed, 78 insertions(+)
 create mode 100644 pkgs/development/libraries/qt-6/modules/qtdeclarative/collect-qml-imports-from-additional-prefixes.patch

diff --git a/pkgs/development/libraries/qt-6/modules/qtdeclarative/collect-qml-imports-from-additional-prefixes.patch b/pkgs/development/libraries/qt-6/modules/qtdeclarative/collect-qml-imports-from-additional-prefixes.patch
new file mode 100644
index 000000000000..48b726c8788d
--- /dev/null
+++ b/pkgs/development/libraries/qt-6/modules/qtdeclarative/collect-qml-imports-from-additional-prefixes.patch
@@ -0,0 +1,75 @@
+diff --git a/src/qml/Qt6QmlMacros.cmake b/src/qml/Qt6QmlMacros.cmake
+index 3dafee0..09015dc 100644
+--- a/src/qml/Qt6QmlMacros.cmake
++++ b/src/qml/Qt6QmlMacros.cmake
+@@ -1621,6 +1621,11 @@ function(_qt_internal_extend_qml_import_paths import_paths_var)
+     set(local_var ${${import_paths_var}})
+ 
+     _qt_internal_get_main_qt_qml_import_paths(qt_import_paths)
++    _qt_internal_get_additional_qml_import_paths(additional_import_paths)
++    list(APPEND qt_import_paths ${additional_import_paths})
++    if(qt_import_paths)
++        list(REMOVE_DUPLICATES qt_import_paths)
++    endif()
+ 
+     # Append the paths instead of prepending them, to ensure Qt import paths are searched after
+     # any target or build dir specific import paths.
+@@ -4600,6 +4605,45 @@ function(_qt_internal_get_main_qt_qml_import_paths out_var)
+     set(${out_var} "${qml_import_paths}" PARENT_SCOPE)
+ endfunction()
+ 
++# Collect QML import paths from QT_ADDITIONAL_PACKAGES_PREFIX_PATH (both CMake
++# variable and environment variable), including split-output prefixes that
++# contain QML modules without a lib/cmake directory.
++function(_qt_internal_get_additional_qml_import_paths out_var)
++    set(qml_import_paths "")
++    if("${QT6_INSTALL_QML}" STREQUAL "")
++        set(${out_var} "" PARENT_SCOPE)
++        return()
++    endif()
++
++    set(additional_prefixes "")
++    if(NOT "${QT_ADDITIONAL_PACKAGES_PREFIX_PATH}" STREQUAL "")
++        list(APPEND additional_prefixes ${QT_ADDITIONAL_PACKAGES_PREFIX_PATH})
++    endif()
++    if(DEFINED ENV{QT_ADDITIONAL_PACKAGES_PREFIX_PATH}
++       AND NOT "$ENV{QT_ADDITIONAL_PACKAGES_PREFIX_PATH}" STREQUAL "")
++        set(prefixes_from_env "$ENV{QT_ADDITIONAL_PACKAGES_PREFIX_PATH}")
++        if(NOT CMAKE_HOST_WIN32)
++            string(REPLACE ":" ";" prefixes_from_env "${prefixes_from_env}")
++        endif()
++        list(APPEND additional_prefixes ${prefixes_from_env})
++    endif()
++
++    foreach(prefix IN LISTS additional_prefixes)
++        file(TO_CMAKE_PATH "${prefix}" prefix)
++        set(root "${prefix}")
++        __qt_internal_reverse_prefix_path_from_cmake_dir(root "${prefix}")
++        set(candidate "${root}/${QT6_INSTALL_QML}")
++        if(IS_DIRECTORY "${candidate}")
++            list(APPEND qml_import_paths "${candidate}")
++        endif()
++    endforeach()
++
++    if(qml_import_paths)
++        list(REMOVE_DUPLICATES qml_import_paths)
++    endif()
++    set(${out_var} "${qml_import_paths}" PARENT_SCOPE)
++endfunction()
++
+ function(_qt_internal_collect_target_qml_import_paths out_var target)
+     set(qml_import_paths "")
+     # Get custom import paths provided during qt_add_qml_module call.
+@@ -4672,7 +4716,11 @@ function(_qt_internal_collect_qml_import_paths out_var target)
+ 
+     # Add the Qt import paths last.
+     _qt_internal_get_main_qt_qml_import_paths(qt_main_import_paths)
+-    list(APPEND qml_import_paths ${qt_main_import_paths})
++    _qt_internal_get_additional_qml_import_paths(additional_import_paths)
++    list(APPEND qml_import_paths ${qt_main_import_paths} ${additional_import_paths})
++    if(qml_import_paths)
++        list(REMOVE_DUPLICATES qml_import_paths)
++    endif()
+ 
+     set(${out_var} "${qml_import_paths}" PARENT_SCOPE)
+ endfunction()
diff --git a/pkgs/development/libraries/qt-6/modules/qtdeclarative/default.nix b/pkgs/development/libraries/qt-6/modules/qtdeclarative/default.nix
index bad86544fe92..09397d875adf 100644
--- a/pkgs/development/libraries/qt-6/modules/qtdeclarative/default.nix
+++ b/pkgs/development/libraries/qt-6/modules/qtdeclarative/default.nix
@@ -36,6 +36,9 @@ qtModule {
     # add version specific QML import path
     ./use-versioned-import-path.patch
 
+    # collect QML import paths from split-output prefixes without lib/cmake
+    ./collect-qml-imports-from-additional-prefixes.patch
+
     # revert codesigning change on Darwin that doesn't work with our signing tools
     (fetchpatch {
       url = "https://github.com/qt/qtdeclarative/commit/a7084abd9778b955d80e7419e82f6f7b92f7978d.diff";
