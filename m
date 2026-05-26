From: =?utf-8?q?Ila=C3=AF_Deutel?= <root@ilai.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] amber-lang: add versionCheckHook, include unstable in updateScript
Date: Tue, 26 May 2026 17:25:10 +0000
Message-ID: <524518.patch.61af9b9ab1c6@nixpkgs.nixlore.dev>
In-Reply-To: <524518@nixpkgs.nixlore.dev>
References: <524518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524518/commits/61af9b9ab1c612fd4e2f1d91db26ca1b3c89ecd3
X-GitHub-Login: ilai-deutel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/am/amber-lang/package.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/am/amber-lang/package.nix b/pkgs/by-name/am/amber-lang/package.nix
index a704fbd47fa1..40efcab57a60 100644
--- a/pkgs/by-name/am/amber-lang/package.nix
+++ b/pkgs/by-name/am/amber-lang/package.nix
@@ -7,6 +7,7 @@
   gnused,
   makeWrapper,
   installShellFiles,
+  versionCheckHook,
   stdenv,
   runCommand,
   amber-lang,
@@ -62,8 +63,13 @@ rustPlatform.buildRustPackage rec {
       --bash <($out/bin/amber completion)
   '';
 
+  nativeInstallCheckInputs = [
+    versionCheckHook
+  ];
+  doInstallCheck = true;
+
   passthru = {
-    updateScript = nix-update-script { };
+    updateScript = nix-update-script { extraArgs = [ "--version=unstable" ]; };
     tests.run = runCommand "amber-lang-eval-test" { nativeBuildInputs = [ amber-lang ]; } ''
       diff -U3 --color=auto <(amber eval 'echo "Hello, World"') <(echo 'Hello, World')
       touch $out
