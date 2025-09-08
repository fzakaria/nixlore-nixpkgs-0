From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.torchrl: 0.9.2 -> 0.10.0
Date: Mon, 08 Sep 2025 12:13:09 +0000
Message-ID: <441191.patch.dfbce9a4d45d@nixpkgs.nixlore.dev>
In-Reply-To: <441191@nixpkgs.nixlore.dev>
References: <441191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441191/commits/dfbce9a4d45d67edf7f7add221f6c5133f6b12ea
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/pytorch/rl/compare/v0.9.2...v0.10.0

Changelog: https://github.com/pytorch/rl/releases/tag/v0.10.0
---
 .../python-modules/torchrl/default.nix        | 51 ++++++++++++++++---
 1 file changed, 44 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/torchrl/default.nix b/pkgs/development/python-modules/torchrl/default.nix
index b4f2d48a021a..891d98f35a3c 100644
--- a/pkgs/development/python-modules/torchrl/default.nix
+++ b/pkgs/development/python-modules/torchrl/default.nix
@@ -5,22 +5,29 @@
   fetchFromGitHub,
 
   # build-system
+  cmake,
   ninja,
+  numpy,
+  pybind11,
   setuptools,
-  which,
+  torch,
 
   # dependencies
   cloudpickle,
-  numpy,
   packaging,
+  pyvers,
   tensordict,
-  torch,
 
   # optional-dependencies
   # atari
   gymnasium,
+  # brax
+  brax,
+  jax,
   # checkpointing
   torchsnapshot,
+  # dm-control
+  dm-control,
   # gym-continuous
   mujoco,
   # llm
@@ -36,6 +43,8 @@
   sentencepiece,
   transformers,
   vllm,
+  # marl
+  pettingzoo,
   # offline-data
   h5py,
   huggingface-hub,
@@ -64,33 +73,51 @@
 
 buildPythonPackage rec {
   pname = "torchrl";
-  version = "0.9.2";
+  version = "0.10.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "pytorch";
     repo = "rl";
     tag = "v${version}";
-    hash = "sha256-6rU5+J70T0E7+60jihsjwlLls8jJlxKi3nmrL0xm2c0=";
+    hash = "sha256-DqLB1JnQ96cxVEzcXra1hFVfrN7eXTlTwPtlPClnaBA=";
   };
 
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace-fail "pybind11[global]" "pybind11"
+  '';
+
   build-system = [
+    cmake
     ninja
+    numpy
+    pybind11
     setuptools
-    which
+    torch
   ];
+  dontUseCmakeConfigure = true;
 
   dependencies = [
     cloudpickle
     numpy
     packaging
     tensordict
+    pyvers
     torch
   ];
 
   optional-dependencies = {
-    atari = gymnasium.optional-dependencies.atari;
+    atari = [
+      gymnasium
+    ]
+    ++ gymnasium.optional-dependencies.atari;
+    brax = [
+      brax
+      jax
+    ];
     checkpointing = [ torchsnapshot ];
+    dm-control = [ dm-control ];
     gym-continuous = [
       gymnasium
       mujoco
@@ -109,6 +136,11 @@ buildPythonPackage rec {
       transformers
       vllm
     ];
+    marl = [
+      # dm-meltingpot (unpackaged)
+      pettingzoo
+      # vmas (unpackaged)
+    ];
     offline-data = [
       h5py
       huggingface-hub
@@ -120,10 +152,15 @@ buildPythonPackage rec {
       torchvision
       tqdm
     ];
+    open-spiel = [
+      # open-spiel (unpackaged)
+    ];
     rendering = [ moviepy ];
+    replay-buffer = [ torch ];
     utils = [
       git
       hydra-core
+      # hydra-submitit-launcher (unpackaged)
       tensorboard
       tqdm
       wandb
