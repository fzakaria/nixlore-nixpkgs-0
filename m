From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] arping: modernize
Date: Sun, 28 Dec 2025 00:39:39 +0000
Message-ID: <474682.patch.f3bf691435c8@nixpkgs.nixlore.dev>
In-Reply-To: <474682@nixpkgs.nixlore.dev>
References: <474682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474682/commits/f3bf691435c8342e01e636882eea5115b1b08f4a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updated the package.nix for arping to use tag instead of rev and added changelog URL.
---
 pkgs/by-name/ar/arping/package.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ar/arping/package.nix b/pkgs/by-name/ar/arping/package.nix
index 05110fcc3942..2423e9e9696f 100644
--- a/pkgs/by-name/ar/arping/package.nix
+++ b/pkgs/by-name/ar/arping/package.nix
@@ -14,7 +14,7 @@ stdenv.mkDerivation rec {
   src = fetchFromGitHub {
     owner = "ThomasHabets";
     repo = "arping";
-    rev = "arping-${version}";
+    tag = "arping-${version}";
     hash = "sha256-GfIH38LWSayaFXIxi3M3QDkkoYzJoAHMK+hvQgXL1iQ=";
   };
 
@@ -30,7 +30,8 @@ stdenv.mkDerivation rec {
   meta = {
     description = "Broadcasts a who-has ARP packet on the network and prints answers";
     homepage = "https://github.com/ThomasHabets/arping";
-    license = with lib.licenses; [ gpl2Plus ];
+    changelog = "https://github.com/ThomasHabets/arping/releases/tag/${src.tag}";
+    license = lib.licenses.gpl2Plus;
     maintainers = with lib.maintainers; [ michalrus ];
     platforms = lib.platforms.unix;
     mainProgram = "arping";
