From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] pciutils: use tag, --replace-fail
Date: Tue, 24 Nov 2026 13:26:43 +0000
Message-ID: <592571.patch.114ae2ecbc2e@nixpkgs.nixlore.dev>
In-Reply-To: <592571@nixpkgs.nixlore.dev>
References: <592571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592571/commits/114ae2ecbc2edb6d4f763255a0172d39985ee6b2
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pc/pciutils/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pc/pciutils/package.nix b/pkgs/by-name/pc/pciutils/package.nix
index f8dd341d06c4..ef13e2316468 100644
--- a/pkgs/by-name/pc/pciutils/package.nix
+++ b/pkgs/by-name/pc/pciutils/package.nix
@@ -20,7 +20,7 @@ stdenv.mkDerivation (finalAttrs: {
   src = fetchFromGitHub {
     owner = "pciutils";
     repo = "pciutils";
-    rev = "v${finalAttrs.version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-fPtOhUz8Hlo0ajCZbNOwT4fiuL8HlFQ7NGk+nQpmKZM=";
   };
 
@@ -34,7 +34,7 @@ stdenv.mkDerivation (finalAttrs: {
   strictDeps = true;
 
   preConfigure = lib.optionalString (!stdenv.cc.isGNU) ''
-    substituteInPlace Makefile --replace 'CC=$(CROSS_COMPILE)gcc' ""
+    substituteInPlace Makefile --replace-fail 'CC=$(CROSS_COMPILE)gcc' ""
   '';
 
   enableParallelBuilding = true;
