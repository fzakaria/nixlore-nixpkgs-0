From: "kyehn" <kyehn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] termbg: use finalAttrs
Date: Wed, 10 Sep 2025 12:52:04 +0000
Message-ID: <441760.patch.3e49627fa777@nixpkgs.nixlore.dev>
In-Reply-To: <441760@nixpkgs.nixlore.dev>
References: <441760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441760/commits/3e49627fa777cfacb4c85ae18531d86e2d0cccbb
X-GitHub-Login: kyehn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/te/termbg/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/te/termbg/package.nix b/pkgs/by-name/te/termbg/package.nix
index 76f746597068..2ec2d99a6cfb 100644
--- a/pkgs/by-name/te/termbg/package.nix
+++ b/pkgs/by-name/te/termbg/package.nix
@@ -5,14 +5,14 @@
   nix-update-script,
 }:
 
-rustPlatform.buildRustPackage rec {
+rustPlatform.buildRustPackage (finalAttrs: {
   pname = "termbg";
   version = "0.6.2";
 
   src = fetchFromGitHub {
     owner = "dalance";
     repo = "termbg";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-JVRl0BCuU6duFcFZr3Rs8dgS+ikwCKe5/z3JgjAikiw=";
   };
 
@@ -29,7 +29,7 @@ rustPlatform.buildRustPackage rec {
   meta = {
     description = "Program for terminal background color detection";
     homepage = "https://github.com/dalance/termbg";
-    changelog = "https://github.com/dalance/termbg/blob/${src.rev}/CHANGELOG.md";
+    changelog = "https://github.com/dalance/termbg/blob/${finalAttrs.src.rev}/CHANGELOG.md";
     license = with lib.licenses; [
       mit
       asl20
@@ -37,4 +37,4 @@ rustPlatform.buildRustPackage rec {
     maintainers = with lib.maintainers; [ pinpox ];
     mainProgram = "termbg";
   };
-}
+})
