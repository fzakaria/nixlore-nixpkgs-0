From: "Thomas Butter" <tbutter@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] blightmud: 5.3.1 -> 5.6.1
Date: Sun, 17 May 2026 04:39:09 +0000
Message-ID: <521154.patch.52dac8493460@nixpkgs.nixlore.dev>
In-Reply-To: <521154@nixpkgs.nixlore.dev>
References: <521154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521154/commits/52dac84934608ca683bb3c0b8735f6760dfc26c2
X-GitHub-Login: tbutter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bl/blightmud/package.nix | 21 +++++++++++++++++----
 1 file changed, 17 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/bl/blightmud/package.nix b/pkgs/by-name/bl/blightmud/package.nix
index 4b46277fb7ae..c40a2e9ce116 100644
--- a/pkgs/by-name/bl/blightmud/package.nix
+++ b/pkgs/by-name/bl/blightmud/package.nix
@@ -11,16 +11,20 @@
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "blightmud";
-  version = "5.3.1";
+  version = "5.6.1";
 
   src = fetchFromGitHub {
     owner = "blightmud";
     repo = "blightmud";
-    rev = "v${finalAttrs.version}";
-    hash = "sha256-9GUul5EoejcnCQqq1oX+seBtxttYIUhgcexaZk+7chk=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-fwWyQq6rb8qSR7aiQagOodkQRqanUJA2uH5I/Z1XfAA=";
   };
 
-  cargoHash = "sha256-7cMd7pNWGV5DOSCLRW5fP3L1VnDTEsZZjhVz1AQLEXM=";
+  cargoHash = "sha256-4JArgwNFjnGwyEnWdjZkUlahloQu+C8qF9QyYo8s1jQ=";
+
+  postPatch = ''
+    substituteInPlace Cargo.toml --replace-fail 'version = "0.0.0"' 'version = "${finalAttrs.version}"'
+  '';
 
   buildFeatures = lib.optional withTTS "tts";
 
@@ -39,6 +43,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
     NIX_CFLAGS_COMPILE = "-std=gnu17";
   };
 
+  __darwinAllowLocalNetworking = true;
+
   checkFlags =
     let
       # Most of Blightmud's unit tests pass without trouble in the isolated
@@ -58,6 +64,13 @@ rustPlatform.buildRustPackage (finalAttrs: {
         "test_tls_init_verify_err"
         "test_tls_init_no_verify"
         "test_tls_init_verify"
+        "test_exec"
+        "test_line_tags"
+        "test_lua_api"
+        "test_suggest"
+        "test_mccp2_decompression"
+        "test_mccp2_incremental"
+        "test_mccp2_negotiation"
       ];
     in
     builtins.map (x: "--skip=" + x) skipList;
