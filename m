From: "Marcin Serwin" <marcin@serwin.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] taradino: add update script
Date: Thu, 18 Dec 2025 19:00:48 +0000
Message-ID: <472133.patch.74fdf75ff3ad@nixpkgs.nixlore.dev>
In-Reply-To: <472133@nixpkgs.nixlore.dev>
References: <472133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472133/commits/74fdf75ff3adff1b99cd8de3871f5d3f8112b927
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Marcin Serwin <marcin@serwin.dev>
---
 pkgs/by-name/ta/taradino/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/ta/taradino/package.nix b/pkgs/by-name/ta/taradino/package.nix
index 7b3aef8e2819..3816f22749f1 100644
--- a/pkgs/by-name/ta/taradino/package.nix
+++ b/pkgs/by-name/ta/taradino/package.nix
@@ -3,6 +3,7 @@
   stdenv,
   fetchFromGitHub,
   fetchzip,
+  nix-update-script,
   ninja,
   cmake,
   SDL2,
@@ -58,6 +59,8 @@ stdenv.mkDerivation (finalAttrs: {
     unzip -d "$out/${datadir}" ${sharewareData}/ROTTSW13.SHR
   '';
 
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     description = "SDL2 port of Rise of the Triad";
     mainProgram = "taradino" + lib.optionalString buildShareware "-shareware";
