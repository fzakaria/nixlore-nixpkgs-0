From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] nvidia-modprobe: cleanup, modernize
Date: Wed, 11 Nov 2026 15:44:12 +0000
Message-ID: <586777.patch.e496a3df097e@nixpkgs.nixlore.dev>
In-Reply-To: <586777@nixpkgs.nixlore.dev>
References: <586777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586777/commits/e496a3df097ea179669baab839376f5a0ca602c0
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nv/nvidia-modprobe/package.nix | 13 +++++++++----
 1 file changed, 9 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/nv/nvidia-modprobe/package.nix b/pkgs/by-name/nv/nvidia-modprobe/package.nix
index 341e02c47285..bab8ea823b8f 100644
--- a/pkgs/by-name/nv/nvidia-modprobe/package.nix
+++ b/pkgs/by-name/nv/nvidia-modprobe/package.nix
@@ -12,7 +12,7 @@ stdenv.mkDerivation (finalAttrs: {
   src = fetchFromGitHub {
     owner = "NVIDIA";
     repo = "nvidia-modprobe";
-    rev = finalAttrs.version;
+    tag = finalAttrs.version;
     hash = "sha256-aj8GeAdRqX5/zSHkaqfETjklbphVR7EH1oEqABQIlOs=";
   };
 
@@ -23,12 +23,17 @@ stdenv.mkDerivation (finalAttrs: {
     })
   ];
 
-  nativeBuildInputs = [ gnum4 ];
-
   postPatch = ''
-    substituteInPlace utils.mk --replace-fail "/usr/local" "$out"
+    substituteInPlace utils.mk \
+      --replace-fail \
+        "/usr/local" \
+        "$out"
   '';
 
+  nativeBuildInputs = [
+    gnum4
+  ];
+
   meta = {
     description = "Load the NVIDIA kernel module and create NVIDIA character device files";
     homepage = "https://github.com/NVIDIA/nvidia-modprobe";
