From: "Anthony Roussel" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] sonic-server: use versionCheckHook
Date: Sun, 26 Jul 2026 12:48:05 +0000
Message-ID: <545941.patch.03f0d91e5acb@nixpkgs.nixlore.dev>
In-Reply-To: <545941@nixpkgs.nixlore.dev>
References: <545941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545941/commits/03f0d91e5acbdbcc8eaa3939e18b7a00e51c36a8
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/so/sonic-server/package.nix | 14 +++++---------
 1 file changed, 5 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/so/sonic-server/package.nix b/pkgs/by-name/so/sonic-server/package.nix
index c13d08129ac2..f40d3b88c98b 100644
--- a/pkgs/by-name/so/sonic-server/package.nix
+++ b/pkgs/by-name/so/sonic-server/package.nix
@@ -5,8 +5,7 @@
   nix-update-script,
   nixosTests,
   rustPlatform,
-  sonic-server,
-  testers,
+  versionCheckHook,
 }:
 
 rustPlatform.buildRustPackage rec {
@@ -43,14 +42,11 @@ rustPlatform.buildRustPackage rec {
   # Found argument '--test-threads' which wasn't expected, or isn't valid in this context
   doCheck = false;
 
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+
   passthru = {
-    tests = {
-      inherit (nixosTests) sonic-server;
-      version = testers.testVersion {
-        command = "sonic --version";
-        package = sonic-server;
-      };
-    };
+    tests.sonic-server = nixosTests.sonic-server;
     updateScript = nix-update-script { };
   };
 
