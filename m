From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.paddlepaddle: remove cudatoolkit
Date: Sun, 04 Oct 2026 20:26:10 +0000
Message-ID: <570269.patch.657f3163a5a6@nixpkgs.nixlore.dev>
In-Reply-To: <570269@nixpkgs.nixlore.dev>
References: <570269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570269/commits/657f3163a5a6da7ab0481f85578e8587d27d5687
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 .../python-modules/paddlepaddle/default.nix            | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/paddlepaddle/default.nix b/pkgs/development/python-modules/paddlepaddle/default.nix
index 536fa2ff107b..f706470bff6b 100644
--- a/pkgs/development/python-modules/paddlepaddle/default.nix
+++ b/pkgs/development/python-modules/paddlepaddle/default.nix
@@ -32,7 +32,7 @@ let
   version = sources.version;
   format = "wheel";
   pyShortVersion = "cp${lib.replaceStrings [ "." ] [ "" ] python.pythonVersion}";
-  cudaVersion = "cu${lib.replaceStrings [ "." ] [ "" ] cudaPackages.cudatoolkit.version}";
+  cudaVersion = "cu${lib.replaceStrings [ "." ] [ "" ] cudaPackages.cudaMajorMinorVersion}";
 
   throwSystem = throw "Unsupported system: ${stdenv.hostPlatform.system}";
   systemSources = sources."${stdenv.hostPlatform.system}" or throwSystem;
@@ -125,8 +125,12 @@ buildPythonPackage {
           ++ lib.optionals cudaSupport (
             with cudaPackages;
             [
-              cudatoolkit.lib
-              cudatoolkit.out
+              cuda_cudart
+              cuda_nvrtc
+              libcublas
+              libcurand
+              libcusolver
+              libcusparse
               cudnn
             ]
           )
