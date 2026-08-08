From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] metabigor: modernize
Date: Sat, 08 Aug 2026 19:46:12 +0000
Message-ID: <550576.patch.517c9f1a0513@nixpkgs.nixlore.dev>
In-Reply-To: <550576@nixpkgs.nixlore.dev>
References: <550576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550576/commits/517c9f1a0513a40726fc7bae867c5ef30aa08770
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/me/metabigor/package.nix | 12 +++++++-----
 1 file changed, 7 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/me/metabigor/package.nix b/pkgs/by-name/me/metabigor/package.nix
index e61df2b864bf..9e0d49f96687 100644
--- a/pkgs/by-name/me/metabigor/package.nix
+++ b/pkgs/by-name/me/metabigor/package.nix
@@ -2,6 +2,7 @@
   lib,
   buildGoModule,
   fetchFromGitHub,
+  versionCheckHook,
 }:
 
 buildGoModule (finalAttrs: {
@@ -17,18 +18,19 @@ buildGoModule (finalAttrs: {
 
   vendorHash = "sha256-hqFu2sUh2M0vO7/Zm46IW0Zlbx9Q8uwEnD8WXL8SC14=";
 
-  ldflags = [
-    "-w"
-    "-s"
-  ];
+  ldflags = [ "-s" ];
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
 
   # Disabled for now as there are some failures ("undefined:")
   doCheck = false;
 
+  doInstallCheck = true;
+
   meta = {
     description = "Tool to perform OSINT tasks";
     homepage = "https://github.com/j3ssie/metabigor";
-    changelog = "https://github.com/j3ssie/metabigor/releases/tag/v${finalAttrs.version}";
+    changelog = "https://github.com/j3ssie/metabigor/releases/tag/v${finalAttrs.src.tag}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ fab ];
     mainProgram = "metabigor";
