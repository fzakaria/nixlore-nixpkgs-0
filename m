From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] python3Packages.lerobot: fix
Date: Fri, 24 Jul 2026 18:05:38 +0000
Message-ID: <545322.patch.cc6f47fac11e@nixpkgs.nixlore.dev>
In-Reply-To: <545322@nixpkgs.nixlore.dev>
References: <545322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545322/commits/cc6f47fac11e91520e91d2c94cbdc91952bc200c
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/lerobot/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/python-modules/lerobot/default.nix b/pkgs/development/python-modules/lerobot/default.nix
index a590ec3b506a..1a1d6504b577 100644
--- a/pkgs/development/python-modules/lerobot/default.nix
+++ b/pkgs/development/python-modules/lerobot/default.nix
@@ -52,13 +52,16 @@ buildPythonPackage (finalAttrs: {
   dontUseCmakeConfigure = true;
 
   pythonRelaxDeps = [
+    "cmake"
     "draccus"
     "numpy"
     "packaging"
+    "setuptools"
     "torch"
     "torchvision"
   ];
   dependencies = [
+    cmake
     draccus
     einops
     gymnasium
@@ -69,6 +72,7 @@ buildPythonPackage (finalAttrs: {
     pillow
     requests
     safetensors
+    setuptools
     termcolor
     torch
     torchcodec
