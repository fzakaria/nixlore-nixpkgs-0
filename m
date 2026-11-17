From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] net-cpp: 3.2.2 -> 3.2.3
Date: Tue, 17 Nov 2026 19:14:14 +0000
Message-ID: <589618.patch.583f0eb41d6c@nixpkgs.nixlore.dev>
In-Reply-To: <589618@nixpkgs.nixlore.dev>
References: <589618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589618/commits/583f0eb41d6c2525737e3bf0364180aaff761c82
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: OPNA2608 <opna2608@protonmail.com>
---
 pkgs/by-name/ne/net-cpp/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ne/net-cpp/package.nix b/pkgs/by-name/ne/net-cpp/package.nix
index ed512636724d..c691a7e4b022 100644
--- a/pkgs/by-name/ne/net-cpp/package.nix
+++ b/pkgs/by-name/ne/net-cpp/package.nix
@@ -30,13 +30,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "net-cpp";
-  version = "3.2.2";
+  version = "3.2.3";
 
   src = fetchFromGitLab {
     owner = "ubports";
     repo = "development/core/lib-cpp/net-cpp";
     tag = finalAttrs.version;
-    hash = "sha256-6isbPSzoPcnqbv6+ju/Arbcy+PgFxFF376d4CGmQ6wM=";
+    hash = "sha256-etlyfM7gGNL3mG7kn5xpd821M6QKoCiqJtTMcXRGtjs=";
   };
 
   outputs = [
@@ -74,8 +74,8 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   cmakeFlags = [
-    # https://gitlab.com/ubports/development/core/lib-cpp/net-cpp/-/work_items/7
-    (lib.cmakeBool "ENABLE_WERROR" false)
+    # For catching upcoming issues & reporting them to upstream
+    (lib.cmakeBool "ENABLE_WERROR" true)
   ];
 
   env.FONTCONFIG_FILE = makeFontsConf { fontDirectories = [ ]; };
