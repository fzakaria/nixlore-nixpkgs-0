From: "Joseph LaFreniere" <git@lafreniere.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 073/100] oxlint: switch to finalAttrs
Date: Fri, 01 Aug 2025 20:22:30 +0000
Message-ID: <430209.patch.e082620399f8@nixpkgs.nixlore.dev>
In-Reply-To: <430209@nixpkgs.nixlore.dev>
References: <430209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430209/commits/e082620399f8a66a1b127a2a3c500dfe07788c0a
X-GitHub-Login: fm7-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ox/oxlint/package.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/ox/oxlint/package.nix b/pkgs/by-name/ox/oxlint/package.nix
index 2ee5a4f40e92..78913e2b48d2 100644
--- a/pkgs/by-name/ox/oxlint/package.nix
+++ b/pkgs/by-name/ox/oxlint/package.nix
@@ -5,14 +5,14 @@
   rust-jemalloc-sys,
 }:
 
-rustPlatform.buildRustPackage rec {
+rustPlatform.buildRustPackage (finalAttrs: {
   pname = "oxlint";
   version = "1.6.0";
 
   src = fetchFromGitHub {
     owner = "oxc-project";
     repo = "oxc";
-    tag = "oxlint_v${version}";
+    tag = "oxlint_v${finalAttrs.version}";
     hash = "sha256-URgz9k89WgYfCu9OlNCZk5wRt8upt58rIxFWa90L+OQ=";
   };
 
@@ -22,20 +22,20 @@ rustPlatform.buildRustPackage rec {
     rust-jemalloc-sys
   ];
 
-  env.OXC_VERSION = version;
+  env.OXC_VERSION = finalAttrs.version;
 
   cargoBuildFlags = [
     "--bin=oxlint"
     "--bin=oxc_language_server"
   ];
-  cargoTestFlags = cargoBuildFlags;
+  cargoTestFlags = finalAttrs.cargoBuildFlags;
 
   meta = {
     description = "Collection of JavaScript tools written in Rust";
     homepage = "https://github.com/oxc-project/oxc";
-    changelog = "https://github.com/oxc-project/oxc/releases/tag/${src.tag}";
+    changelog = "https://github.com/oxc-project/oxc/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ figsoda ];
     mainProgram = "oxlint";
   };
-}
+})
