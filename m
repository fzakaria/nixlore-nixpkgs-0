From: "Ashish SHUKLA" <ashish.is@lostca.se>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jool: Unbreak with linux kernel >= 6.18
Date: Sun, 21 Dec 2025 15:11:34 +0000
Message-ID: <472975.patch.7341e0fb3098@nixpkgs.nixlore.dev>
In-Reply-To: <472975@nixpkgs.nixlore.dev>
References: <472975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472975/commits/7341e0fb3098ddf9da0453d50153107f3501d23a
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Courtesy: https://gitlab.alpinelinux.org/alpine/aports/-/commit/039d64c4c48ab3533c46e012a7e218ce40a5aa9d
(cherry picked from commit 50b8fd1ff95f6011c981546b07999ef52335869b)
---
 pkgs/os-specific/linux/jool/default.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/os-specific/linux/jool/default.nix b/pkgs/os-specific/linux/jool/default.nix
index 0af71b24ac95..b9694444867a 100644
--- a/pkgs/os-specific/linux/jool/default.nix
+++ b/pkgs/os-specific/linux/jool/default.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  fetchpatch,
   kernel,
   kernelModuleMakeFlags,
   nixosTests,
@@ -16,6 +17,13 @@ stdenv.mkDerivation {
 
   src = sourceAttrs.src;
 
+  patches = lib.optionals (lib.versionAtLeast kernel.version "6.18.0") [
+    (fetchpatch {
+      url = "https://gitlab.alpinelinux.org/alpine/aports/-/raw/3.23-stable/community/jool-modules-lts/kernel-6.18.patch";
+      hash = "sha256-EtV95YaOzPU3e/8NQvUtAH/RWiV16djeKrnvSgYybCQ=";
+    })
+  ];
+
   nativeBuildInputs = kernel.moduleBuildDependencies;
   hardeningDisable = [ "pic" ];
 
