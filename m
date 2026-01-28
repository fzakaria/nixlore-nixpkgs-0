From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/19] router: fix cargoTestFlags/cargoBuildFlags for structuredAttrs
Date: Wed, 28 Jan 2026 11:18:51 +0000
Message-ID: <484699.patch.37b3c09cb002@nixpkgs.nixlore.dev>
In-Reply-To: <484699@nixpkgs.nixlore.dev>
References: <484699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484699/commits/37b3c09cb002e435b4c7a9bf7edacd0ecfa5c914
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ro/router/package.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ro/router/package.nix b/pkgs/by-name/ro/router/package.nix
index 34820633cdc7..bbdfe1339043 100644
--- a/pkgs/by-name/ro/router/package.nix
+++ b/pkgs/by-name/ro/router/package.nix
@@ -37,10 +37,11 @@ rustPlatform.buildRustPackage rec {
 
   # The v8 package will try to download a `librusty_v8.a` release at build time to our read-only filesystem
   # To avoid this we pre-download the file and export it via RUSTY_V8_ARCHIVE
-  RUSTY_V8_ARCHIVE = callPackage ./librusty_v8.nix { };
+  env.RUSTY_V8_ARCHIVE = callPackage ./librusty_v8.nix { };
 
   cargoTestFlags = [
-    "-- --skip=query_planner::tests::missing_typename_and_fragments_in_requires"
+    "--"
+    "--skip=query_planner::tests::missing_typename_and_fragments_in_requires"
   ];
 
   passthru = {
