From: "Justin Restivo" <justin@restivo.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] barlow: move 404ing src to github
Date: Sat, 20 Dec 2025 16:54:44 +0000
Message-ID: <472748.patch.a0a837c08d88@nixpkgs.nixlore.dev>
In-Reply-To: <472748@nixpkgs.nixlore.dev>
References: <472748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472748/commits/a0a837c08d881e360bca2e803a37478171efc45d
X-GitHub-Login: DieracDelta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ba/barlow/package.nix | 11 ++++++-----
 1 file changed, 6 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/ba/barlow/package.nix b/pkgs/by-name/ba/barlow/package.nix
index 077d4bc8536b..67fdf32c04af 100644
--- a/pkgs/by-name/ba/barlow/package.nix
+++ b/pkgs/by-name/ba/barlow/package.nix
@@ -1,17 +1,18 @@
 {
   lib,
   stdenvNoCC,
-  fetchzip,
+  fetchFromGitHub,
 }:
 
 stdenvNoCC.mkDerivation rec {
   pname = "barlow";
   version = "1.422";
 
-  src = fetchzip {
-    url = "https://tribby.com/fonts/barlow/download/barlow-${version}.zip";
-    stripRoot = false;
-    hash = "sha256-aHAGPEgBkH41r7HR0D74OGCa7ta7Uo8Mgq4YVtYOwU8=";
+  src = fetchFromGitHub {
+    owner = "jpt";
+    repo = "barlow";
+    tag = "${version}";
+    hash = "sha256-FG68o6qN/296RhSNDHFXYXbkhlXSZJgGhVjzlJqsksY=";
   };
 
   installPhase = ''
