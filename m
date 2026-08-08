From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] lammps: set explicit `updateScript = nix-update-script`
Date: Sat, 08 Aug 2026 07:52:04 +0000
Message-ID: <550417.patch.ab43e703b73f@nixpkgs.nixlore.dev>
In-Reply-To: <550417@nixpkgs.nixlore.dev>
References: <550417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550417/commits/ab43e703b73f5f22ffbb66ef8fa5f29cb2a967cf
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/la/lammps/package.nix | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/la/lammps/package.nix b/pkgs/by-name/la/lammps/package.nix
index c547c82bcc66..7eea3d5d9355 100644
--- a/pkgs/by-name/la/lammps/package.nix
+++ b/pkgs/by-name/la/lammps/package.nix
@@ -44,11 +44,12 @@
   # Extra `buildInputs` - meant for packages that require more inputs
   extraBuildInputs ? [ ],
   extraNativeBuildInputs ? [ ],
+
+  # passthru
+  nix-update-script,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
-  # LAMMPS has weird versioning convention. Updates should go smoothly with:
-  # nix-update --commit lammps --version-regex 'stable_(.*)'
   version = "22Jul2025_update5";
   pname = "lammps";
 
@@ -78,6 +79,12 @@ stdenv.mkDerivation (finalAttrs: {
     inherit extraCmakeFlags;
     inherit extraBuildInputs;
     inherit extraNativeBuildInputs;
+    updateScript = nix-update-script {
+      extraArgs = [
+        "--version-regex"
+        "stable_(.*)"
+      ];
+    };
   };
   cmakeFlags = [
     (lib.cmakeBool "BUILD_SHARED_LIBS" true)
