From: "Marie Ramlow" <marie@marie.cologne>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openjdk: set vendor build flags
Date: Fri, 04 Dec 2026 21:32:20 +0000
Message-ID: <597673.patch.7888b711d870@nixpkgs.nixlore.dev>
In-Reply-To: <597673@nixpkgs.nixlore.dev>
References: <597673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597673/commits/7888b711d8709330da3b2382ea66f09fcd6bce91
X-GitHub-Login: NyCodeGHG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/compilers/openjdk/generic.nix | 22 ++++++++-----------
 1 file changed, 9 insertions(+), 13 deletions(-)

diff --git a/pkgs/development/compilers/openjdk/generic.nix b/pkgs/development/compilers/openjdk/generic.nix
index d72c3d51c3da..c1e505996406 100644
--- a/pkgs/development/compilers/openjdk/generic.nix
+++ b/pkgs/development/compilers/openjdk/generic.nix
@@ -273,7 +273,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   propagatedBuildInputs = [ setJavaClassPath ];
 
-  nativeInstallCheckInputs = lib.optionals atLeast23 [
+  nativeInstallCheckInputs = lib.optionals atLeast11 [
     versionCheckHook
   ];
 
@@ -301,21 +301,17 @@ stdenv.mkDerivation (finalAttrs: {
     "--with-stdc++lib=dynamic"
     "--with-zlib=system"
     "--with-giflib=system"
+    "--with-vendor-name=NixOS"
+    "--with-vendor-url=https://nixos.org/"
+    "--with-vendor-bug-url=https://github.com/NixOS/nixpkgs/issues"
+    "--with-vendor-vm-bug-url=https://github.com/NixOS/nixpkgs/issues"
   ]
   ++ lib.optional (atLeast11 && isCross) "--with-build-jdk=${jdk-bootstrap'.home}"
   ++ (
-    if atLeast23 then
+    if atLeast11 then
       [
         "--with-version-string=${version}"
-        "--with-vendor-version-string=(nix)"
-      ]
-    else if atLeast11 then
-      lib.optionals atLeast17 [
-        "--with-version-build=${versionBuild}"
-        "--with-version-opt=nixos"
-      ]
-      ++ [
-        "--with-version-pre="
+        "--with-vendor-version-string=(NixOS)"
       ]
     else
       [
@@ -442,12 +438,12 @@ stdenv.mkDerivation (finalAttrs: {
     DISABLE_HOTSPOT_OS_VERSION_CHECK = "ok";
   };
 
-  versionCheckProgram = lib.optionalString atLeast23 "${placeholder "out"}/bin/java";
+  versionCheckProgram = lib.optionalString atLeast11 "${placeholder "out"}/bin/java";
 
   # Fails with "No rule to make target 'y'."
   doCheck = false;
 
-  doInstallCheck = atLeast23;
+  doInstallCheck = atLeast11;
 
   postPatch = ''
     chmod +x configure
