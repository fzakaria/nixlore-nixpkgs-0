From: =?utf-8?q?Ant=C3=B4nio_Camargo?= <apcamargo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] tytanic: add version test
Date: Wed, 30 Sep 2026 17:28:21 +0000
Message-ID: <568741.patch.85356ad7dcc0@nixpkgs.nixlore.dev>
In-Reply-To: <568741@nixpkgs.nixlore.dev>
References: <568741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568741/commits/85356ad7dcc0dfddef252a25374551abeb94afcc
X-GitHub-Login: apcamargo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ty/tytanic/package.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ty/tytanic/package.nix b/pkgs/by-name/ty/tytanic/package.nix
index 8d0cdf40abf8..067f6f0b96ef 100644
--- a/pkgs/by-name/ty/tytanic/package.nix
+++ b/pkgs/by-name/ty/tytanic/package.nix
@@ -7,6 +7,8 @@
   pkg-config,
   openssl,
   nix-update-script,
+  testers,
+  tytanic,
   versionCheckHook,
 }:
 
@@ -53,10 +55,13 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   doInstallCheck = true;
   nativeInstallCheckInputs = [ versionCheckHook ];
-  versionCheckProgramArg = "--version";
 
   passthru = {
     updateScript = nix-update-script { };
+
+    tests.version = testers.testVersion {
+      package = tytanic;
+    };
   };
 
   meta = {
