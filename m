From: "Tom Hunze" <dev@thunze.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/14] lvtk: drop gtkmm2 dependency
Date: Sun, 09 Aug 2026 15:06:54 +0000
Message-ID: <550819.patch.fb10c389d255@nixpkgs.nixlore.dev>
In-Reply-To: <550819@nixpkgs.nixlore.dev>
References: <550819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550819/commits/fb10c389d2552066223305b9847290ed95791a29
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

gtk2 is deprecated. Upstream doesn't require it anymore [1].

Tracking: https://github.com/NixOS/nixpkgs/issues/410814

[1] https://gitlab.com/lvtk/lvtk/-/work_items/48
---
 pkgs/by-name/lv/lvtk/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/lv/lvtk/package.nix b/pkgs/by-name/lv/lvtk/package.nix
index f84dd1bac181..66e0b8cc650e 100644
--- a/pkgs/by-name/lv/lvtk/package.nix
+++ b/pkgs/by-name/lv/lvtk/package.nix
@@ -3,7 +3,7 @@
   stdenv,
   fetchFromGitHub,
   boost,
-  gtkmm2,
+  libx11,
   lv2,
   pkg-config,
   python3,
@@ -32,7 +32,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   buildInputs = [
     boost
-    gtkmm2
+    libx11
     lv2
     pugl
   ];
