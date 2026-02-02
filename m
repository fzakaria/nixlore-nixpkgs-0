From: "andreashgk" <andreas@hgk.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] iroh-{dns-server,relay}: 0.95.1 -> 0.96.0
Date: Mon, 02 Feb 2026 13:08:39 +0000
Message-ID: <486280.patch.6f1cdfed2083@nixpkgs.nixlore.dev>
In-Reply-To: <486280@nixpkgs.nixlore.dev>
References: <486280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486280/commits/6f1cdfed2083f59854add1d1793eeeb3673d3ece
X-GitHub-Login: andreashgk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/iroh/default.nix | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/networking/iroh/default.nix b/pkgs/tools/networking/iroh/default.nix
index fdb4f8196b53..86d3af8ead0e 100644
--- a/pkgs/tools/networking/iroh/default.nix
+++ b/pkgs/tools/networking/iroh/default.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  lld,
   fetchFromGitHub,
   rustPlatform,
 }:
@@ -11,16 +12,16 @@ let
     }:
     rustPlatform.buildRustPackage rec {
       pname = name;
-      version = "0.95.1";
+      version = "0.96.0";
 
       src = fetchFromGitHub {
         owner = "n0-computer";
         repo = "iroh";
         rev = "v${version}";
-        hash = "sha256-YxifH/mH6x6b8J5xyG+/f18o9ngmiLVKvRaDgIv3ok8=";
+        hash = "sha256-J7FiKIBFUnTUJJwzwzfyk7+CK0UKlAPNFjVDDGlHMqM=";
       };
 
-      cargoHash = "sha256-MdJpGCLf90fTjbJKHCrLLZbLyb4gmQn4SsF5iCqNVVI=";
+      cargoHash = "sha256-W8PVysQffGuxBIDpcZ77ujOQ5KBED6svwEXPeZpQmTc=";
 
       buildFeatures = cargoFeatures;
       cargoBuildFlags = [
@@ -28,6 +29,10 @@ let
         name
       ];
 
+      nativeBuildInputs = [
+        lld
+      ];
+
       # Some tests require network access which is not available in nix build sandbox.
       doCheck = false;
 
