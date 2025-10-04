From: "Alex Martens" <alex@thinglab.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tealdeer: 1.7.2 -> 1.8.0
Date: Sat, 04 Oct 2025 00:02:17 +0000
Message-ID: <448381.patch.f06f75069477@nixpkgs.nixlore.dev>
In-Reply-To: <448381@nixpkgs.nixlore.dev>
References: <448381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448381/commits/f06f750694775f4b2e1eee5275b08a1bfaa4f572
X-GitHub-Login: newAM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/te/tealdeer/package.nix | 12 +++++++-----
 1 file changed, 7 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/te/tealdeer/package.nix b/pkgs/by-name/te/tealdeer/package.nix
index 614c70df5315..50d51740a66e 100644
--- a/pkgs/by-name/te/tealdeer/package.nix
+++ b/pkgs/by-name/te/tealdeer/package.nix
@@ -7,16 +7,16 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "tealdeer";
-  version = "1.7.2";
+  version = "1.8.0";
 
   src = fetchFromGitHub {
-    owner = "dbrgn";
+    owner = "tealdeer-rs";
     repo = "tealdeer";
     rev = "v${version}";
-    hash = "sha256-GZN7WE12f3MEoBfswag0O04UOCmZeYwt5CbYwddmwHs=";
+    hash = "sha256-TJdmcxxUmAiEb4lLrLrRIJIGs1iC0mjHBOECOHDB1Uc=";
   };
 
-  cargoHash = "sha256-Zk2L4cq7j9CkSc+cnZRWwhtfWP6y5faiMVGFFNkBwwA=";
+  cargoHash = "sha256-HJFJWJezEUE2/ZukDfEROegdPxakpu+TX6W+2x0KmkQ=";
 
   nativeBuildInputs = [ installShellFiles ];
 
@@ -37,11 +37,13 @@ rustPlatform.buildRustPackage rec {
     "--skip test_quiet_old_cache"
     "--skip test_spaces_find_command"
     "--skip test_update_cache"
+    "--skip test_update_language_arg"
   ];
 
   meta = with lib; {
     description = "Very fast implementation of tldr in Rust";
-    homepage = "https://github.com/dbrgn/tealdeer";
+    homepage = "https://github.com/tealdeer-rs/tealdeer";
+    changelog = "https://github.com/tealdeer-rs/tealdeer/blob/v${version}/CHANGELOG.md";
     maintainers = with maintainers; [
       davidak
       newam
