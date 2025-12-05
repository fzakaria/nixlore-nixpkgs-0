From: "Benjamin Sparks" <b.sparks@alugha.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] eb-garamond: disable ttfautohint's GUI
Date: Fri, 05 Dec 2025 16:56:16 +0000
Message-ID: <468171.patch.99a697368892@nixpkgs.nixlore.dev>
In-Reply-To: <468171@nixpkgs.nixlore.dev>
References: <468171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468171/commits/99a697368892e5e48a39c2e0a1e2b9c7ac7a411c
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 68b124821aa9272e7c4f28f8909b26710eae593d)
---
 pkgs/by-name/eb/eb-garamond/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/eb/eb-garamond/package.nix b/pkgs/by-name/eb/eb-garamond/package.nix
index e2417fd380b7..e839dbea17c5 100644
--- a/pkgs/by-name/eb/eb-garamond/package.nix
+++ b/pkgs/by-name/eb/eb-garamond/package.nix
@@ -3,7 +3,7 @@
   stdenvNoCC,
   fetchFromGitHub,
   python3,
-  ttfautohint,
+  ttfautohint-nox,
 }:
 stdenvNoCC.mkDerivation rec {
   pname = "eb-garamond";
@@ -18,7 +18,7 @@ stdenvNoCC.mkDerivation rec {
 
   nativeBuildInputs = [
     (python3.withPackages (p: [ p.fontforge ]))
-    ttfautohint
+    ttfautohint-nox
   ];
 
   postPatch = ''
