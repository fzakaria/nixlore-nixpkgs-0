From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] vigra: add passthru.doc
Date: Mon, 20 Jul 2026 17:04:34 +0000
Message-ID: <543910.patch.b8b56187d2fb@nixpkgs.nixlore.dev>
In-Reply-To: <543910@nixpkgs.nixlore.dev>
References: <543910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543910/commits/b8b56187d2fbed7fe6c4b081190de9634304a55c
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vi/vigra/package.nix | 30 ++++++++++++++++++++++++++++++
 1 file changed, 30 insertions(+)

diff --git a/pkgs/by-name/vi/vigra/package.nix b/pkgs/by-name/vi/vigra/package.nix
index dc8a1bc896a5..b893097004b4 100644
--- a/pkgs/by-name/vi/vigra/package.nix
+++ b/pkgs/by-name/vi/vigra/package.nix
@@ -4,6 +4,7 @@
   fetchFromGitHub,
   boost,
   cmake,
+  doxygen,
   fftw,
   fftwSinglePrec,
   hdf5,
@@ -79,10 +80,39 @@ stdenv.mkDerivation (finalAttrs: {
   '';
 
   passthru = {
+    doc =
+      (finalAttrs.overrideAttrs (
+        finalAttrs: previousAttrs: {
+          outputs = [
+            "out"
+            "doc"
+          ];
+          cmakeFlags = [
+            (lib.cmakeBool "BUILD_DOCS" true)
+            (lib.cmakeBool "CMAKE_SKIP_INSTALL_ALL_DEPENDENCY" true)
+          ];
+          postPatch = previousAttrs.postPatch or "" + ''
+            substituteInPlace src/impex/CMakeLists.txt \
+              --replace-fail "INSTALL(TARGETS vigraimpex" "INSTALL(TARGETS vigraimpex OPTIONAL"
+          '';
+          nativeBuildInputs = previousAttrs.nativeBuildInputs ++ [
+            doxygen
+            python3
+          ];
+          buildInputs = [
+            python3
+          ];
+          buildFlags = [
+            "doc"
+          ];
+          passthru = removeAttrs previousAttrs.passthru [ "doc" ];
+        }
+      )).doc;
     tests = {
       check = finalAttrs.overrideAttrs (previousAttrs: {
         doCheck = stdenv.buildPlatform.canExecute stdenv.hostPlatform;
       });
+      inherit (finalAttrs.passthru) doc;
     };
     updateScript = writeShellScript "update-vigra" ''
       latestVersion=$(curl ''${GITHUB_TOKEN:+-u ":$GITHUB_TOKEN"} --fail --silent https://api.github.com/repos/ukoethe/vigra/releases/latest | ${lib.getExe jq} --raw-output .tag_name | sed -E 's/Version-([0-9]+)-([0-9]+)-([0-9]+)/\1.\2.\3/')
