From: "thesleepyraven" <thesleepyraven@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: mycustomapplication
Date: Thu, 16 Jul 2026 12:12:00 +0000
Message-ID: <542550.c4991667429@nixpkgs.nixlore.dev>
In-Reply-To: <542550@nixpkgs.nixlore.dev>
References: <542550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/542550#issuecomment-4991667429
X-GitHub-Login: thesleepyraven
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have successfully built my app by applying the following diff in local copy of nixpkgs
```diff --git a/pkgs/development/compilers/dart/package-source-builders/sqlcipher_flutter_libs/default.nix b/pkgs/development/compilers/dart/package-source-builders/sqlcipher_flutter_libs/default.nix
index ee889802b835..a95fd69983f6 100644
--- a/pkgs/development/compilers/dart/package-source-builders/sqlcipher_flutter_libs/default.nix
+++ b/pkgs/development/compilers/dart/package-source-builders/sqlcipher_flutter_libs/default.nix
@@ -37,17 +37,17 @@ stdenv.mkDerivation rec {
     runHook preInstall
 
     cp -r "$src" "$out"
-    _replace() {
-      # --replace-fail messes with the file if it fails (is empty afterwards) so we do this instead
-      if cat "$out/linux/CMakeLists.txt" | grep "$1" >/dev/null 2>/dev/null; then
-        substituteInPlace "$out/linux/CMakeLists.txt" --replace "$1" "file://$2"
-      else
-        return 2
-      fi
-    }
+    # _replace() {
+    #   # --replace-fail messes with the file if it fails (is empty afterwards) so we do this instead
+    #   if cat "$out/linux/CMakeLists.txt" | grep "$1" >/dev/null 2>/dev/null; then
+    #     substituteInPlace "$out/linux/CMakeLists.txt" --replace "$1" "file://$2"
+    #   else
+    #     return 2
+    #   fi
+    # }
 
-    ${lib.concatMapAttrsStringSep " || " (_: v: ''_replace "${v.url}" "${v.file}"'') artifacts} || \
-    (echo "unknown version of sqlcipher, please add to pkgs/development/compilers/dart/package-source-builders/sqlcipher_flutter_libs" && cat linux/CMakeLists.txt | grep "https://storage.*" -o && exit 2)
+    # ${lib.concatMapAttrsStringSep " || " (_: v: ''_replace "${v.url}" "${v.file}"'') artifacts} || \
+    # (echo "unknown version of sqlcipher, please add to pkgs/development/compilers/dart/package-source-builders/sqlcipher_flutter_libs" && cat linux/CMakeLists.txt | grep "https://storage.*" -o && exit 2)
 
     runHook postInstall
   '';
```

```diff --git a/pkgs/development/compilers/dart/package-source-builders/sqlite3/default.nix b/pkgs/development/compilers/dart/package-source-builders/sqlite3/default.nix
index d296c881b80f..512a188da513 100644
--- a/pkgs/development/compilers/dart/package-source-builders/sqlite3/default.nix
+++ b/pkgs/development/compilers/dart/package-source-builders/sqlite3/default.nix
@@ -20,9 +20,16 @@ stdenv.mkDerivation (finalAttrs: {
     preFixupHooks+=(sqliteFixupHook)
   '';
 
-  postPatch = lib.optionalString (lib.versionAtLeast version "3.2.0") ''
-    substituteInPlace lib/src/hook/description.dart \
-      --replace-fail "return PrecompiledFromGithubAssets(LibraryType.sqlite3);" "return LookupSystem('sqlite3');"
+  postPatch = ''
+    ${lib.optionalString (lib.versionAtLeast version "3.2.0" && lib.versionOlder version "3.4.0") ''
+      substituteInPlace lib/src/hook/description.dart \
+        --replace-fail "return PrecompiledFromGithubAssets(LibraryType.sqlite3);" "return LookupSystem('sqlite3');"
+    ''}
+
+    ${lib.optionalString (lib.versionAtLeast version "3.4.0") ''
+      substituteInPlace lib/src/hook/compile/description.dart \
+        --replace-fail "return fromGitHub(LibraryType.sqlite3);" "return LookupSystem('sqlite3');"
+    ''}
   '';
 
   installPhase = ''
```

```diff --git a/pkgs/development/compilers/dart/package-source-builders/sqlite3_flutter_libs/default.nix b/pkgs/development/compilers/dart/package-source-builders/sqlite3_flutter_libs/default.nix
index 7584e0c1eeae..d34446bc72cb 100644
--- a/pkgs/development/compilers/dart/package-source-builders/sqlite3_flutter_libs/default.nix
+++ b/pkgs/development/compilers/dart/package-source-builders/sqlite3_flutter_libs/default.nix
@@ -10,7 +10,7 @@ stdenv.mkDerivation {
   inherit (src) passthru;
 
   postPatch = ''
-    cp ${./CMakeLists.txt} linux/CMakeLists.txt
+    # cp ${./CMakeLists.txt} linux/CMakeLists.txt
   '';
 
 
```
