From: "Tom Hunze" <dev@thunze.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] openmoji-{black,color}: use top-level `fonttools`
Date: Sat, 17 Oct 2026 13:42:54 +0000
Message-ID: <575266.patch.dce61895fb59@nixpkgs.nixlore.dev>
In-Reply-To: <575266@nixpkgs.nixlore.dev>
References: <575266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575266/commits/dce61895fb59de58918826f72e7edbe9625b3b2c
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream runs the `ttx` binary during build.
---
 pkgs/data/fonts/openmoji/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/data/fonts/openmoji/default.nix b/pkgs/data/fonts/openmoji/default.nix
index 7ae29579bdb8..107bcd8d78dc 100644
--- a/pkgs/data/fonts/openmoji/default.nix
+++ b/pkgs/data/fonts/openmoji/default.nix
@@ -2,8 +2,8 @@
   lib,
   stdenvNoCC,
   fetchFromGitHub,
+  fonttools,
   nanoemoji,
-  python3Packages,
   woff2,
   xmlstarlet,
   # available color formats: ["cbdt" "glyf_colr_0" "glyf_colr_1" "sbix" "picosvgz" "untouchedsvgz"]
@@ -57,8 +57,8 @@ stdenvNoCC.mkDerivation rec {
   ];
 
   nativeBuildInputs = [
+    fonttools
     nanoemoji
-    python3Packages.fonttools
     woff2
     xmlstarlet
   ];
