From: "moni-dz" <lythe1107@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] contour: fix build on darwin
Date: Sat, 29 Nov 2025 10:18:10 +0000
Message-ID: <466210.patch.ae90bba15e33@nixpkgs.nixlore.dev>
In-Reply-To: <466210@nixpkgs.nixlore.dev>
References: <466210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466210/commits/ae90bba15e332362d7de958e2813d55e5af3abe2
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 92b163cbc9ccd7a18a985536e02fd261257a690c)
---
 pkgs/by-name/co/contour/package.nix              | 11 +++++++----
 .../contour/remove-deep-flag-from-codesign.diff  | 16 ++++++++++++++++
 2 files changed, 23 insertions(+), 4 deletions(-)
 create mode 100644 pkgs/by-name/co/contour/remove-deep-flag-from-codesign.diff

diff --git a/pkgs/by-name/co/contour/package.nix b/pkgs/by-name/co/contour/package.nix
index 61307ebbdf4d..df7d41f4883b 100644
--- a/pkgs/by-name/co/contour/package.nix
+++ b/pkgs/by-name/co/contour/package.nix
@@ -37,7 +37,10 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-jgasZhdcJ+UF3VIl8HLcxBayvbA/dkaOG8UtANRgeP4=";
   };
 
-  patches = [ ./dont-fix-app-bundle.diff ];
+  patches = lib.optionals stdenv.hostPlatform.isDarwin [
+    ./dont-fix-app-bundle.diff
+    ./remove-deep-flag-from-codesign.diff
+  ];
 
   outputs = [
     "out"
@@ -82,17 +85,17 @@ stdenv.mkDerivation (finalAttrs: {
     mkdir -p $out/nix-support $terminfo/share
   ''
   + lib.optionalString stdenv.hostPlatform.isDarwin ''
-    mkdir $out/Applications
+    mkdir $out/Applications $out/bin
     cp -r $out/contour.app/Contents/Resources/terminfo $terminfo/share
     mv $out/contour.app $out/Applications
-    ln -s $out/bin $out/Applications/contour.app/Contents/MacOS
+    ln -s $out/Applications/contour.app/Contents/MacOS/contour $out/bin/contour
   ''
   + lib.optionalString stdenv.hostPlatform.isLinux ''
     mv $out/share/terminfo $terminfo/share/
+    rm -r $out/share/contour
   ''
   + ''
     echo "$terminfo" >> $out/nix-support/propagated-user-env-packages
-    rm -r $out/share/contour
   '';
 
   passthru.tests.test = nixosTests.terminal-emulators.contour;
diff --git a/pkgs/by-name/co/contour/remove-deep-flag-from-codesign.diff b/pkgs/by-name/co/contour/remove-deep-flag-from-codesign.diff
new file mode 100644
index 000000000000..c4166b41d963
--- /dev/null
+++ b/pkgs/by-name/co/contour/remove-deep-flag-from-codesign.diff
@@ -0,0 +1,16 @@
+diff --git a/remove-deep-flag-from-codesign.diff b/remove-deep-flag-from-codesign.diff
+new file mode 100644
+index 0000000000..e69de29bb2
+diff --git a/src/contour/CMakeLists.txt b/src/contour/CMakeLists.txt
+index 3c7ac83720..55e6830bfc 100644
+--- a/src/contour/CMakeLists.txt
++++ b/src/contour/CMakeLists.txt
+@@ -510,7 +510,7 @@
+         # Ensure code signature
+         execute_process(
+             WORKING_DIRECTORY \"${CMAKE_CURRENT_BINARY_DIR}\"
+-            COMMAND codesign --force --deep --sign \"${CODE_SIGN_CERTIFICATE_ID}\" \"${BUNDLE_APP}\"
++            COMMAND codesign --force --sign \"${CODE_SIGN_CERTIFICATE_ID}\" \"${BUNDLE_APP}/Contents/MacOS/contour\"
+         )
+     ")
+ else()
