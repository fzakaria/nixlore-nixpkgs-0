From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] portmod: fix the sandbox and openmw detection on darwin
Date: Tue, 01 Dec 2026 23:42:16 +0000
Message-ID: <596342.patch.656febd3ac24@nixpkgs.nixlore.dev>
In-Reply-To: <596342@nixpkgs.nixlore.dev>
References: <596342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596342/commits/656febd3ac24a7fe99826db71dd9417d4cb28d1d
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/po/portmod/package.nix | 15 ++++++++++++++-
 1 file changed, 14 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/po/portmod/package.nix b/pkgs/by-name/po/portmod/package.nix
index 85bab29f1af7..997ceff752a6 100644
--- a/pkgs/by-name/po/portmod/package.nix
+++ b/pkgs/by-name/po/portmod/package.nix
@@ -2,6 +2,7 @@
   lib,
   bubblewrap,
   cacert,
+  cctools,
   fetchFromGitLab,
   git,
   imagemagick,
@@ -52,7 +53,9 @@ let
     imagemagick
     openmw
   ]
-  ++ lib.optionals stdenv.hostPlatform.isLinux [ bubblewrap ];
+  ++ lib.optionals stdenv.hostPlatform.isLinux [ bubblewrap ]
+  # portmod runs otool to find the libraries the sandbox must allow
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [ cctools ];
 
 in
 python3Packages.buildPythonApplication {
@@ -71,6 +74,12 @@ python3Packages.buildPythonApplication {
       --replace '"setuptools-rust"' ""
   '';
 
+  # let sandboxed pybuilds read the Nix store, where python and its libraries live
+  postPatch = ''
+    substituteInPlace portmod/execute.py \
+      --replace-fail '"/opt",' '"/opt", "/nix/store",'
+  '';
+
   nativeBuildInputs = with python3Packages; [
     setuptools
     wheel
@@ -135,6 +144,10 @@ python3Packages.buildPythonApplication {
 
     makeWrapperArgs+=("--prefix" "GIT_SSL_CAINFO" ":" "${cacert}/etc/ssl/certs/ca-bundle.crt" \
       "--prefix" "PATH" ":" "${lib.makeBinPath bin-programs}")
+  ''
+  # openmw-mods only looks for /Applications/OpenMW.app on darwin
+  + lib.optionalString stdenv.hostPlatform.isDarwin ''
+    makeWrapperArgs+=("--set-default" "OPENMW_VERSION_FILE" "${openmw}/Applications/OpenMW.app/Contents/Resources/resources/version")
   '';
 
   meta = {
