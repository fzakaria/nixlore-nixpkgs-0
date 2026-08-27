From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] tpsecore: set updateScript
Date: Thu, 27 Aug 2026 21:57:08 +0000
Message-ID: <557179.patch.ced298cee5e2@nixpkgs.nixlore.dev>
In-Reply-To: <557179@nixpkgs.nixlore.dev>
References: <557179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557179/commits/ced298cee5e29b7b63cc8baca8cd0da2bfbbe230
X-GitHub-Login: vodkya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tp/tpsecore/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/tp/tpsecore/package.nix b/pkgs/by-name/tp/tpsecore/package.nix
index 2ff5b3a7d9dc..15b13b0106b8 100644
--- a/pkgs/by-name/tp/tpsecore/package.nix
+++ b/pkgs/by-name/tp/tpsecore/package.nix
@@ -1,6 +1,7 @@
 {
   lib,
   fetchFromGitLab,
+  nix-update-script,
   rustPlatform,
   rustc,
   writableTmpDirAsHomeHook,
@@ -48,6 +49,8 @@ rustPlatform.buildRustPackage {
 
   doCheck = false;
 
+  passthru.updateScript = nix-update-script { extraArgs = [ "--version=branch" ]; };
+
   meta = {
     description = "Self contained toolkit for creating, editing, and previewing TPSE files";
     homepage = "https://gitlab.com/UniQMG/tpsecore";
