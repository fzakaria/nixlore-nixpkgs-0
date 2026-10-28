From: "eymeric" <hatchchien@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] esp-generate: 1.4.0 -> 2.0.0
Date: Wed, 28 Oct 2026 09:17:38 +0000
Message-ID: <579980.patch.bed497b7550a@nixpkgs.nixlore.dev>
In-Reply-To: <579980@nixpkgs.nixlore.dev>
References: <579980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579980/commits/bed497b7550a4dc9a38c97b4c1871cc3282ee60b
X-GitHub-Login: hatch01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/es/esp-generate/package.nix | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/es/esp-generate/package.nix b/pkgs/by-name/es/esp-generate/package.nix
index 4e18e93a152d..8c285059583a 100644
--- a/pkgs/by-name/es/esp-generate/package.nix
+++ b/pkgs/by-name/es/esp-generate/package.nix
@@ -1,21 +1,24 @@
 {
   lib,
   fetchFromGitHub,
+  gitMinimal,
   rustPlatform,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "esp-generate";
-  version = "1.4.0";
+  version = "2.0.0";
 
   src = fetchFromGitHub {
     owner = "esp-rs";
     repo = "esp-generate";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-oWWAaos1OwI72AfgadKmtg/QAVV5SI6OKsA1OKHKKbQ=";
+    hash = "sha256-PG6IryXm2ntp7A5lm9IOWtlH9uLvavHg9LBLvP57iGQ=";
   };
 
-  cargoHash = "sha256-xzuwgGtWeDif3kH/x9jqw+dmF5iiJgmavKO0k5Fvyxo=";
+  cargoHash = "sha256-v+IP/XChhgFNyFlt1IeIICKIvOpQBi/xId7qkPnPlcQ=";
+
+  nativeCheckInputs = [ gitMinimal ];
 
   meta = {
     description = "Template generation tool to create no_std applications targeting Espressif's chips";
