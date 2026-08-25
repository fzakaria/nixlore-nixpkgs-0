From: "Vanilla" <osu_Vanilla@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] influxdb3: Fix the wrong server type header
Date: Tue, 25 Aug 2026 07:21:02 +0000
Message-ID: <556329.patch.4cade5a2f167@nixpkgs.nixlore.dev>
In-Reply-To: <556329@nixpkgs.nixlore.dev>
References: <556329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556329/commits/4cade5a2f167bc8fd2b62f67f7ad8af98c96e9bb
X-GitHub-Login: VergeDX
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/in/influxdb3/package.nix | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/in/influxdb3/package.nix b/pkgs/by-name/in/influxdb3/package.nix
index ffa6d4a932cf..bc97978c7a25 100644
--- a/pkgs/by-name/in/influxdb3/package.nix
+++ b/pkgs/by-name/in/influxdb3/package.nix
@@ -9,7 +9,7 @@
   makeWrapper,
   nix-update-script,
 }:
-rustPlatform.buildRustPackage (finalAttrs: {
+rustPlatform.buildRustPackage {
   pname = "influxdb3";
   version = "3.8.3";
   src = fetchFromGitHub {
@@ -33,6 +33,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   ];
 
   env = {
+    INFLUXDB3_BUILD_VERSION = "Core";
     GIT_HASH = "000000000000000000000000000000000000000000000000000";
     GIT_HASH_SHORT = "0000000";
     PYO3_PYTHON = lib.getExe python3;
@@ -43,8 +44,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
     rm influxdb3_process/build.rs
   '';
 
-  env.INFLUXDB3_BUILD_VERSION = finalAttrs.version;
-
   buildNoDefaultFeatures = true;
   buildFeatures = [
     "aws"
@@ -84,4 +83,4 @@ rustPlatform.buildRustPackage (finalAttrs: {
     maintainers = with lib.maintainers; [ oddlama ];
     mainProgram = "influxdb3";
   };
-})
+}
