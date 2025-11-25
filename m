From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 25/29] maintainers: drop cfhammill
Date: Tue, 25 Nov 2025 18:48:35 +0000
Message-ID: <465018.patch.16a063497cc8@nixpkgs.nixlore.dev>
In-Reply-To: <465018@nixpkgs.nixlore.dev>
References: <465018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465018/commits/16a063497cc85400783b76c1af3bc426086a016f
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Inactive since 2024.
---
 maintainers/maintainer-list.nix                             | 6 ------
 .../modules/services/development/rstudio-server/default.nix | 1 -
 nixos/tests/rstudio-server.nix                              | 1 -
 pkgs/by-name/rs/rstudio/package.nix                         | 1 -
 pkgs/development/python-modules/causal-conv1d/default.nix   | 1 -
 .../python-modules/lm-format-enforcer/default.nix           | 1 -
 pkgs/development/python-modules/mamba-ssm/default.nix       | 1 -
 pkgs/development/python-modules/pyairports/default.nix      | 1 -
 pkgs/development/python-modules/ttach/default.nix           | 1 -
 9 files changed, 14 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 6a7b1e89820f..cd9e98350004 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -4455,12 +4455,6 @@
     githubId = 543423;
     name = "Alex Wied";
   };
-  cfhammill = {
-    email = "cfhammill@gmail.com";
-    github = "cfhammill";
-    githubId = 7467038;
-    name = "Chris Hammill";
-  };
   cfouche = {
     email = "chaddai.fouche@gmail.com";
     github = "Chaddai";
diff --git a/nixos/modules/services/development/rstudio-server/default.nix b/nixos/modules/services/development/rstudio-server/default.nix
index d83029388c3d..83bfee295326 100644
--- a/nixos/modules/services/development/rstudio-server/default.nix
+++ b/nixos/modules/services/development/rstudio-server/default.nix
@@ -22,7 +22,6 @@ in
 {
   meta.maintainers = with lib.maintainers; [
     jbedo
-    cfhammill
   ];
 
   options.services.rstudio-server = {
diff --git a/nixos/tests/rstudio-server.nix b/nixos/tests/rstudio-server.nix
index e561bd309d40..6ae0aa9db174 100644
--- a/nixos/tests/rstudio-server.nix
+++ b/nixos/tests/rstudio-server.nix
@@ -3,7 +3,6 @@
   name = "rstudio-server-test";
   meta.maintainers = with pkgs.lib.maintainers; [
     jbedo
-    cfhammill
   ];
 
   nodes.machine =
diff --git a/pkgs/by-name/rs/rstudio/package.nix b/pkgs/by-name/rs/rstudio/package.nix
index 510a1a39eebb..9fcf2f051d1c 100644
--- a/pkgs/by-name/rs/rstudio/package.nix
+++ b/pkgs/by-name/rs/rstudio/package.nix
@@ -361,7 +361,6 @@ stdenv.mkDerivation rec {
     license = lib.licenses.agpl3Only;
     maintainers = with lib.maintainers; [
       ciil
-      cfhammill
       tomasajt
     ];
     mainProgram = "rstudio" + lib.optionalString server "-server";
diff --git a/pkgs/development/python-modules/causal-conv1d/default.nix b/pkgs/development/python-modules/causal-conv1d/default.nix
index ffc494ce6ff3..c7273b4964cc 100644
--- a/pkgs/development/python-modules/causal-conv1d/default.nix
+++ b/pkgs/development/python-modules/causal-conv1d/default.nix
@@ -62,7 +62,6 @@ buildPythonPackage rec {
     description = "Causal depthwise conv1d in CUDA with a PyTorch interface";
     homepage = "https://github.com/Dao-AILab/causal-conv1d";
     license = licenses.bsd3;
-    maintainers = with maintainers; [ cfhammill ];
     # The package requires CUDA or ROCm, the ROCm build hasn't
     # been completed or tested, so broken if not using cuda.
     broken = !cudaSupport;
diff --git a/pkgs/development/python-modules/lm-format-enforcer/default.nix b/pkgs/development/python-modules/lm-format-enforcer/default.nix
index 339c062244c7..c375566b1848 100644
--- a/pkgs/development/python-modules/lm-format-enforcer/default.nix
+++ b/pkgs/development/python-modules/lm-format-enforcer/default.nix
@@ -37,6 +37,5 @@ buildPythonPackage rec {
     changelog = "https://github.com/noamgat/lm-format-enforcer/releases/tag/${src.tag}";
     homepage = "https://github.com/noamgat/lm-format-enforcer";
     license = licenses.mit;
-    maintainers = with maintainers; [ cfhammill ];
   };
 }
diff --git a/pkgs/development/python-modules/mamba-ssm/default.nix b/pkgs/development/python-modules/mamba-ssm/default.nix
index 54c45d18d90a..edbda8265577 100644
--- a/pkgs/development/python-modules/mamba-ssm/default.nix
+++ b/pkgs/development/python-modules/mamba-ssm/default.nix
@@ -70,7 +70,6 @@ buildPythonPackage rec {
     description = "Linear-Time Sequence Modeling with Selective State Spaces";
     homepage = "https://github.com/state-spaces/mamba";
     license = licenses.asl20;
-    maintainers = with maintainers; [ cfhammill ];
     # The package requires CUDA or ROCm, the ROCm build hasn't
     # been completed or tested, so broken if not using cuda.
     broken = !cudaSupport;
diff --git a/pkgs/development/python-modules/pyairports/default.nix b/pkgs/development/python-modules/pyairports/default.nix
index 6153be35d8ef..8b5918e7bf75 100644
--- a/pkgs/development/python-modules/pyairports/default.nix
+++ b/pkgs/development/python-modules/pyairports/default.nix
@@ -25,6 +25,5 @@ buildPythonPackage rec {
     description = "Package which enables airport lookup by 3-letter IATA code";
     homepage = "https://github.com/ozeliger/pyairports";
     license = licenses.asl20;
-    maintainers = with maintainers; [ cfhammill ];
   };
 }
diff --git a/pkgs/development/python-modules/ttach/default.nix b/pkgs/development/python-modules/ttach/default.nix
index 74510a31f128..8d966664098c 100644
--- a/pkgs/development/python-modules/ttach/default.nix
+++ b/pkgs/development/python-modules/ttach/default.nix
@@ -30,6 +30,5 @@ buildPythonPackage rec {
     description = "Image Test Time Augmentation with PyTorch";
     homepage = "https://github.com/qubvel/ttach";
     license = with licenses; [ mit ];
-    maintainers = with maintainers; [ cfhammill ];
   };
 }
