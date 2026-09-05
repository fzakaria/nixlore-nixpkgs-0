From: "Maxime Brunet" <max@brnt.mx>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tuple: install CLI on Darwin
Date: Sat, 05 Sep 2026 14:36:51 +0000
Message-ID: <560220.patch.e4c58ddb76bd@nixpkgs.nixlore.dev>
In-Reply-To: <560220@nixpkgs.nixlore.dev>
References: <560220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560220/commits/e4c58ddb76bdfd9f95a17b422ae505a35a18ec2b
X-GitHub-Login: maxbrunet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tu/tuple/package.nix | 22 +++++++++++++++++++---
 1 file changed, 19 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/tu/tuple/package.nix b/pkgs/by-name/tu/tuple/package.nix
index 50a6b4931e8b..de03b37bc42a 100644
--- a/pkgs/by-name/tu/tuple/package.nix
+++ b/pkgs/by-name/tu/tuple/package.nix
@@ -5,6 +5,7 @@
   cacert,
   fetchurl,
   fetchzip,
+  installShellFiles,
   makeWrapper,
 }:
 
@@ -26,9 +27,15 @@ tupleStdenv.mkDerivation {
 
   dontUnpack = !isDarwin;
 
-  nativeBuildInputs = lib.optionals (!isDarwin) [
-    makeWrapper
-  ];
+  nativeBuildInputs =
+    if isDarwin then
+      [
+        installShellFiles
+      ]
+    else
+      [
+        makeWrapper
+      ];
 
   installPhase =
     if isDarwin then
@@ -36,6 +43,15 @@ tupleStdenv.mkDerivation {
         runHook preInstall
         mkdir -p $out/Applications
         cp -a $src $out/Applications/Tuple.app
+        mkdir -p $out/bin
+        ln -s ../Applications/Tuple.app/Contents/SharedSupport/bin/tuple $out/bin/tuple
+        # Generate completions from the source path: running the app after
+        # copying it into $out makes macOS lock the bundle (App Management),
+        # after which any chmod inside it fails with EPERM (fixupPhase).
+        $src/Contents/SharedSupport/bin/tuple completion bash >tuple.bash
+        $src/Contents/SharedSupport/bin/tuple completion fish >tuple.fish
+        $src/Contents/SharedSupport/bin/tuple completion zsh >tuple.zsh
+        installShellCompletion tuple.{bash,fish,zsh}
         runHook postInstall
       ''
     else
