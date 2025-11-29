From: "comonad" <hjsdbb1@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] autocorrect: 2.14.1 -> 2.16.2
Date: Sat, 29 Nov 2025 08:19:15 +0000
Message-ID: <466187.patch.821cf9d7f24d@nixpkgs.nixlore.dev>
In-Reply-To: <466187@nixpkgs.nixlore.dev>
References: <466187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466187/commits/821cf9d7f24d8ceb10bc07327b32b9b73fc8f840
X-GitHub-Login: definfo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/au/autocorrect/package.nix | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/au/autocorrect/package.nix b/pkgs/by-name/au/autocorrect/package.nix
index d407e6c99c29..53c0edf5ffb9 100644
--- a/pkgs/by-name/au/autocorrect/package.nix
+++ b/pkgs/by-name/au/autocorrect/package.nix
@@ -2,20 +2,21 @@
   lib,
   rustPlatform,
   fetchFromGitHub,
+  nix-update-script,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "autocorrect";
-  version = "2.14.1";
+  version = "2.16.2";
 
   src = fetchFromGitHub {
     owner = "huacnlee";
     repo = "autocorrect";
-    rev = "5af1bc295d48b0fd04f7dbc35ea99d479f682e78";
-    hash = "sha256-tbN+48a8NnwirJqUci0LgxsvJI0KzuG/aDvV/Yr8Xu8=";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-IpBEmgZ40CFHMISP4tRzt2c2bE2Di9tn8e+/YJPg9RA=";
   };
 
-  cargoHash = "sha256-cEiIs7wvfjP5/tkRtYb2XEZfssw09zkbOrqZsOX9ajQ=";
+  cargoHash = "sha256-sn+72+Qq7qppaiiiMS46RXVhFcm27lCPgXmAIYORKU8=";
 
   cargoBuildFlags = [
     "-p"
@@ -26,6 +27,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
     "autocorrect-cli"
   ];
 
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     description = "Linter and formatter for help you improve copywriting, to correct spaces, punctuations between CJK (Chinese, Japanese, Korean)";
     mainProgram = "autocorrect";
