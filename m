From: "Thomas Butter" <tbutter@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hullcaster: 0.2.0 -> 0.3.0
Date: Sun, 10 May 2026 12:28:05 +0000
Message-ID: <518681.patch.22e73ceb2bd3@nixpkgs.nixlore.dev>
In-Reply-To: <518681@nixpkgs.nixlore.dev>
References: <518681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518681/commits/22e73ceb2bd340a745ab156ce820a4cbd634eb43
X-GitHub-Login: tbutter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hu/hullcaster/package.nix | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/hu/hullcaster/package.nix b/pkgs/by-name/hu/hullcaster/package.nix
index fdba0bec43e5..c03739e53c6b 100644
--- a/pkgs/by-name/hu/hullcaster/package.nix
+++ b/pkgs/by-name/hu/hullcaster/package.nix
@@ -6,25 +6,27 @@
   openssl,
   pkg-config,
   rustPlatform,
+  sqlite,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "hullcaster";
-  version = "0.2.0";
+  version = "0.3.0";
 
   src = fetchFromGitHub {
     owner = "gilcu3";
     repo = "hullcaster";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-BR3klwy6vm6nJ38sgS/PGPQ19n0GJq6eQE97lHmg+kQ=";
+    hash = "sha256-O3MBvadayZ6hryexPX/VN1NUZpHTg/JZATJRIOBgZCg=";
   };
 
-  cargoHash = "sha256-TZmRObtkwrHRy/I6hhacbHUWiajKDLnHafLWIwVM15o=";
+  cargoHash = "sha256-/2prlOy3h+TtACJ9Oa7f9kYiaFGjFhoS8dO26w0fTrk=";
 
   buildInputs = [
     alsa-lib
     dbus
     openssl
+    sqlite
   ];
 
   nativeBuildInputs = [
@@ -34,6 +36,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
   # work around error: Could not create filepath: /homeless-shelter/.local/share
   checkFlags = [
     "--skip=gpodder::tests::gpodder"
+    "--skip=config::tests"
+    "--skip=gpodder::tests"
   ];
 
   meta = {
