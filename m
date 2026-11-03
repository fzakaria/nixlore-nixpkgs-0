From: "Philipp Jungkamp" <philipp@jungkamp.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vpl-gpu-rt: Use github releases for nix-update
Date: Tue, 03 Nov 2026 17:03:20 +0000
Message-ID: <582750.patch.140fbae9b270@nixpkgs.nixlore.dev>
In-Reply-To: <582750@nixpkgs.nixlore.dev>
References: <582750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582750/commits/140fbae9b2708555a0a2659c5d0aab4d20604044
X-GitHub-Login: pjungkamp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vp/vpl-gpu-rt/package.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/by-name/vp/vpl-gpu-rt/package.nix b/pkgs/by-name/vp/vpl-gpu-rt/package.nix
index 2f908969211f..613d4b684cd1 100644
--- a/pkgs/by-name/vp/vpl-gpu-rt/package.nix
+++ b/pkgs/by-name/vp/vpl-gpu-rt/package.nix
@@ -6,6 +6,7 @@
   pkg-config,
   libdrm,
   libva,
+  nix-update-script,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -34,6 +35,13 @@ stdenv.mkDerivation (finalAttrs: {
     libva
   ];
 
+  passthru.updateScript = nix-update-script {
+    extraArgs = [
+      "--use-github-releases"
+      "--version-regex=intel-onevpl-(.*)"
+    ];
+  };
+
   meta = {
     description = "oneAPI Video Processing Library Intel GPU implementation";
     homepage = "https://github.com/intel/vpl-gpu-rt";
