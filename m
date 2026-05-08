From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 31/39] atop: switch to python3Packages set from python3.pkgs
Date: Fri, 08 May 2026 15:50:04 +0000
Message-ID: <518115.patch.fde7bc03b392@nixpkgs.nixlore.dev>
In-Reply-To: <518115@nixpkgs.nixlore.dev>
References: <518115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518115/commits/fde7bc03b392a1a1566e6bb1fe226edadfedb449
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/at/atop/package.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/at/atop/package.nix b/pkgs/by-name/at/atop/package.nix
index 0463c91245ea..da4fdc0e8db9 100644
--- a/pkgs/by-name/at/atop/package.nix
+++ b/pkgs/by-name/at/atop/package.nix
@@ -9,6 +9,7 @@
   findutils,
   systemd,
   python3,
+  python3Packages,
   nixosTests,
   # makes the package unfree via pynvml
   withAtopgpu ? false,
@@ -27,7 +28,7 @@ stdenv.mkDerivation (finalAttrs: {
     pkg-config
   ]
   ++ lib.optionals withAtopgpu [
-    python3.pkgs.wrapPython
+    python3Packages.wrapPython
   ];
 
   buildInputs = [
@@ -40,7 +41,7 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   pythonPath = lib.optionals withAtopgpu [
-    python3.pkgs.pynvml
+    python3Packages.pynvml
   ];
 
   makeFlags = [
