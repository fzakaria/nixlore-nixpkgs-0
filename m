From: "Kenichi Kamiya" <kachick1@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] jsonschema-cli: modernize
Date: Wed, 07 Oct 2026 12:34:08 +0000
Message-ID: <571300.patch.09484b263368@nixpkgs.nixlore.dev>
In-Reply-To: <571300@nixpkgs.nixlore.dev>
References: <571300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571300/commits/09484b263368135761eb818a919af4d75e611a40
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* enable __structuredAttrs
* add meta.platforms

Based on the CI runner matrix:
https://github.com/Stranger6667/jsonschema/blob/rust-v0.58.5/.github/workflows/cli-release.yml#L28-L54
---
 pkgs/by-name/js/jsonschema-cli/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/js/jsonschema-cli/package.nix b/pkgs/by-name/js/jsonschema-cli/package.nix
index 79f8aafc5a9b..c25c5cba2a89 100644
--- a/pkgs/by-name/js/jsonschema-cli/package.nix
+++ b/pkgs/by-name/js/jsonschema-cli/package.nix
@@ -10,6 +10,7 @@
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "jsonschema-cli";
   version = "0.58.5";
+  __structuredAttrs = true;
 
   src = fetchCrate {
     pname = "jsonschema-cli";
@@ -39,5 +40,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
       kachick
     ];
     mainProgram = "jsonschema-cli";
+    platforms = with lib.platforms; unix ++ windows;
   };
 })
