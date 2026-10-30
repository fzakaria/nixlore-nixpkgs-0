From: "2kybe3" <kybe@kybe.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] chess-tui: __structuredAttrs, remove unneeded env, changelog, adopt
Date: Fri, 30 Oct 2026 03:54:17 +0000
Message-ID: <580802.patch.314aca5f61db@nixpkgs.nixlore.dev>
In-Reply-To: <580802@nixpkgs.nixlore.dev>
References: <580802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580802/commits/314aca5f61db8c041f515cb831191b965b8c7a59
X-GitHub-Login: kybe236
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ch/chess-tui/package.nix | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ch/chess-tui/package.nix b/pkgs/by-name/ch/chess-tui/package.nix
index 57e30c965d4b..17349e088daa 100644
--- a/pkgs/by-name/ch/chess-tui/package.nix
+++ b/pkgs/by-name/ch/chess-tui/package.nix
@@ -13,6 +13,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
   pname = "chess-tui";
   version = "2.7.1";
 
+  __structuredAttrs = true;
+
   src = fetchFromGitHub {
     owner = "thomas-mauran";
     repo = "chess-tui";
@@ -37,14 +39,16 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   nativeBuildInputs = [ pkg-config ];
 
-  env.PKG_CONFIG_PATH = "${openssl.dev}/lib/pkgconfig";
-
   passthru.updateScript = nix-update-script { };
 
   meta = {
     description = "Chess TUI implementation in rust";
     homepage = "https://github.com/thomas-mauran/chess-tui";
-    maintainers = with lib.maintainers; [ ByteSudoer ];
+    changelog = "https://github.com/thomas-mauran/chess-tui/releases/tag/${finalAttrs.src.tag}";
+    maintainers = with lib.maintainers; [
+      ByteSudoer
+      kybe236
+    ];
     license = lib.licenses.mit;
     mainProgram = "chess-tui";
   };
