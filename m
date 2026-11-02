From: "rntpts" <git@rntpts.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] attic-client: enable structuredAttrs
Date: Mon, 02 Nov 2026 23:51:30 +0000
Message-ID: <582472.patch.e1e8cb6c7679@nixpkgs.nixlore.dev>
In-Reply-To: <582472@nixpkgs.nixlore.dev>
References: <582472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582472/commits/e1e8cb6c7679ee9e2a20fdc06d7da5674321912b
X-GitHub-Login: rntpts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/at/attic-client/package.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/at/attic-client/package.nix b/pkgs/by-name/at/attic-client/package.nix
index 38a5ca86c26e..ea0dcdf2cef0 100644
--- a/pkgs/by-name/at/attic-client/package.nix
+++ b/pkgs/by-name/at/attic-client/package.nix
@@ -23,6 +23,8 @@ rustPlatform.buildRustPackage {
   pname = "attic";
   version = "0-unstable-2026-07-06";
 
+  __structuredAttrs = true;
+
   src = fetchFromGitHub {
     owner = "zhaofengli";
     repo = "attic";
@@ -37,7 +39,7 @@ rustPlatform.buildRustPackage {
 
   buildInputs = lib.optional needNixInclude nix ++ [ boost ];
 
-  cargoBuildFlags = lib.concatMapStrings (c: "-p ${c} ") crates;
+  cargoBuildFlags = map (c: "--package=${c}") crates;
   cargoHash = "sha256-UGgM78QEWJ2QgbQhxEI+yLYXH6T4ey+1oenPTMlJ3GU=";
 
   env = {
