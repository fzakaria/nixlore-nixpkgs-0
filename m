From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] flake-du: modernize
Date: Mon, 07 Sep 2026 03:36:02 +0000
Message-ID: <560759.patch.283d2a3b8f95@nixpkgs.nixlore.dev>
In-Reply-To: <560759@nixpkgs.nixlore.dev>
References: <560759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560759/commits/283d2a3b8f9594835a58f898c17db6566e9ac013
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/fl/flake-du/package.nix | 25 ++++++++++++++-----------
 1 file changed, 14 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/fl/flake-du/package.nix b/pkgs/by-name/fl/flake-du/package.nix
index 6fb96f9ca1c9..8a3854ccc2b4 100644
--- a/pkgs/by-name/fl/flake-du/package.nix
+++ b/pkgs/by-name/fl/flake-du/package.nix
@@ -1,24 +1,27 @@
 {
   lib,
   rustPlatform,
-  fetchgit,
+  fetchFromGitHub,
+  versionCheckHook,
 }:
-let
-  version = "0.2.0";
-in
-rustPlatform.buildRustPackage {
+
+rustPlatform.buildRustPackage (finalAttrs: {
   pname = "flake-du";
-  inherit version;
+  version = "0.2.0";
 
-  src = fetchgit {
-    url = "https://github.com/kmein/flake-du";
-    rev = "v${version}";
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "kmein";
+    repo = "flake-du";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-mwSZvAEs4RKzIKErnxPhK7J7yhqo1ibDRy0FXoKlsHY=";
   };
 
   cargoHash = "sha256-DYVT9jM9WcgoVSOnoUIWWR9EmNywR1f4xZOAzkbNkCk=";
 
-  __structuredAttrs = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
 
   meta = {
     description = "Tool for managing flake inputs with disk usage insights";
@@ -26,4 +29,4 @@ rustPlatform.buildRustPackage {
     homepage = "https://github.com/kmein/flake-du";
     maintainers = [ lib.maintainers.kmein ];
   };
-}
+})
