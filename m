From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python314Packages.flash-attn: remove psutil from setup_requires as we do not require it because we set MAX_JOBS
Date: Thu, 16 Jul 2026 14:29:05 +0000
Message-ID: <542603.patch.769c438adb12@nixpkgs.nixlore.dev>
In-Reply-To: <542603@nixpkgs.nixlore.dev>
References: <542603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542603/commits/769c438adb12dab0561a0cebd4d442131245c7a7
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/flash-attn/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/python-modules/flash-attn/default.nix b/pkgs/development/python-modules/flash-attn/default.nix
index a0af303ca9e9..5ca662baca03 100644
--- a/pkgs/development/python-modules/flash-attn/default.nix
+++ b/pkgs/development/python-modules/flash-attn/default.nix
@@ -39,6 +39,12 @@ buildPythonPackage.override { inherit (torch) stdenv; } (finalAttrs: {
     hash = "sha256-IgK517JorAf9ERcimusF20HgnuETBNKgnGaOxWBuV/M=";
   };
 
+  # Avoid that MAX_JOBS could be ignored with future updates
+  postPatch = ''
+    substituteInPlace setup.py \
+      --replace-fail '"psutil",' ""
+  '';
+
   preConfigure = ''
     export MAX_JOBS="$NIX_BUILD_CORES"
     export NVCC_THREADS=2
