From: "Maxime Brunet" <max@brnt.mx>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tuple: install shell completions on Linux
Date: Sat, 07 Nov 2026 19:09:21 +0000
Message-ID: <584645.patch.8c3b83d886ae@nixpkgs.nixlore.dev>
In-Reply-To: <584645@nixpkgs.nixlore.dev>
References: <584645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584645/commits/8c3b83d886aefbee6a7845045c10426edf6957c4
X-GitHub-Login: maxbrunet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tu/tuple/package.nix | 19 ++++++++++---------
 1 file changed, 10 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/tu/tuple/package.nix b/pkgs/by-name/tu/tuple/package.nix
index de03b37bc42a..c46a588ee2d1 100644
--- a/pkgs/by-name/tu/tuple/package.nix
+++ b/pkgs/by-name/tu/tuple/package.nix
@@ -27,15 +27,10 @@ tupleStdenv.mkDerivation {
 
   dontUnpack = !isDarwin;
 
-  nativeBuildInputs =
-    if isDarwin then
-      [
-        installShellFiles
-      ]
-    else
-      [
-        makeWrapper
-      ];
+  nativeBuildInputs = [
+    installShellFiles
+    makeWrapper
+  ];
 
   installPhase =
     if isDarwin then
@@ -63,6 +58,12 @@ tupleStdenv.mkDerivation {
         makeWrapper $out/bin/.tuple-wrapped $out/bin/tuple \
           --set-default SSL_CERT_FILE ${cacert}/etc/ssl/certs/ca-bundle.crt
 
+        export XDG_RUNTIME_DIR=/run/user/$UID
+        $out/bin/tuple completion bash >tuple.bash
+        $out/bin/tuple completion fish >tuple.fish
+        $out/bin/tuple completion zsh >tuple.zsh
+        installShellCompletion tuple.{bash,fish,zsh}
+
         runHook postInstall
       '';
 
