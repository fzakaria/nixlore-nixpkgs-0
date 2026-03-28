From: "Andreas" <andreymockba@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/8] telemt: add meta.license
Date: Sat, 28 Mar 2026 01:18:03 +0000
Message-ID: <504272.patch.74534aba3b63@nixpkgs.nixlore.dev>
In-Reply-To: <504272@nixpkgs.nixlore.dev>
References: <504272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504272/commits/74534aba3b6387bfc48318e07b974e81773fe86b
X-GitHub-Login: C0BECTb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/te/telemt/package.nix | 18 ++++++++++++++----
 1 file changed, 14 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/te/telemt/package.nix b/pkgs/by-name/te/telemt/package.nix
index a778949635aa..04827ecd4fc1 100644
--- a/pkgs/by-name/te/telemt/package.nix
+++ b/pkgs/by-name/te/telemt/package.nix
@@ -3,14 +3,15 @@
   rustPlatform,
   fetchFromGitHub,
 }:
-rustPlatform.buildRustPackage rec {
+
+rustPlatform.buildRustPackage (finalAttrs: {
   pname = "telemt";
   version = "3.3.28";
 
   src = fetchFromGitHub {
     owner = "telemt";
     repo = "telemt";
-    tag = version;
+    tag = finalAttrs.version;
     hash = "sha256-u5/HiFIinKvpTItUsBnLhsGhAXN3V2qeeUGmvcFlJI8=";
   };
 
@@ -20,6 +21,15 @@ rustPlatform.buildRustPackage rec {
     mainProgram = "telemt";
     description = "MTProxy for Telegram on Rust + Tokio";
     homepage = "https://github.com/telemt/telemt";
-    maintainers = with lib.maintainers; [ r4v3n6101 ];
+    license = {
+      shortName = "telemt-license";
+      fullName = "TELEMT Public License 3";
+      url = "https://github.com/telemt/telemt/blob/main/LICENSE";
+    };
+    platforms = lib.platforms.all;
+    maintainers = with lib.maintainers; [
+      c0bectb
+      r4v3n6101
+    ];
   };
-}
+})
