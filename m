From: "2kybe3" <kybe@kybe.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gping: 1.20.1 -> 1.20.2, fix updateScript, adopt
Date: Thu, 30 Apr 2026 16:50:30 +0000
Message-ID: <515108.patch.c90617e5dbf3@nixpkgs.nixlore.dev>
In-Reply-To: <515108@nixpkgs.nixlore.dev>
References: <515108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515108/commits/c90617e5dbf3205d2fd3d5a86d2f297edb242fa4
X-GitHub-Login: kybe236
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gp/gping/package.nix | 22 ++++++++++++++++------
 1 file changed, 16 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/gp/gping/package.nix b/pkgs/by-name/gp/gping/package.nix
index 9b32fcd56de5..0a242151664e 100644
--- a/pkgs/by-name/gp/gping/package.nix
+++ b/pkgs/by-name/gp/gping/package.nix
@@ -11,16 +11,18 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "gping";
-  version = "1.20.1";
+  version = "1.20.2";
+
+  __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "orf";
     repo = "gping";
     tag = "gping-v${finalAttrs.version}";
-    hash = "sha256-whHbGZnxOQ/ISyWMl6miuogppZahgXxO3XmhcP6ymIo=";
+    hash = "sha256-5R47STjc8aQZ90SmsXXs86rLlE8YqWOzFRsFeSVkJKo=";
   };
 
-  cargoHash = "sha256-F0QBL7tCCdjnavClqrw8yYxFrY8y4f8h/gcHSpEqBiM=";
+  cargoHash = "sha256-P8v7RNZoycRpYRjjnT5rwBML9tuMvdGQU40uif5xj1c=";
 
   nativeBuildInputs = [ installShellFiles ];
 
@@ -41,14 +43,22 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   nativeInstallCheckInputs = [ versionCheckHook ];
 
-  passthru.updateScript = nix-update-script { };
+  passthru.updateScript = nix-update-script {
+    extraArgs = [
+      "--version-regex"
+      "gping-v(.*)"
+    ];
+  };
 
   meta = {
     description = "Ping, but with a graph";
     homepage = "https://github.com/orf/gping";
-    changelog = "https://github.com/orf/gping/releases/tag/gping-v${finalAttrs.version}";
+    changelog = "https://github.com/orf/gping/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ cafkafk ];
+    maintainers = with lib.maintainers; [
+      cafkafk
+      kybe236
+    ];
     mainProgram = "gping";
   };
 })
