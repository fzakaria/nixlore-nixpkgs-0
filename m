From: "Connor Baker" <ConnorBaker01@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/35] python3Packages.tensorrt: support Python 3.14 with TensorRT 11.1 and newer
Date: Sun, 04 Oct 2026 14:24:46 +0000
Message-ID: <570160.patch.26cd31dde279@nixpkgs.nixlore.dev>
In-Reply-To: <570160@nixpkgs.nixlore.dev>
References: <570160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570160/commits/26cd31dde27902ac33113efee2fe5af6c7f9ddd4
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

TensorRT 11.1 and newer ship wheels for Python 3.14.

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/development/python-modules/tensorrt/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/tensorrt/default.nix b/pkgs/development/python-modules/tensorrt/default.nix
index abb67a63a48b..ee333ade6c39 100644
--- a/pkgs/development/python-modules/tensorrt/default.nix
+++ b/pkgs/development/python-modules/tensorrt/default.nix
@@ -24,8 +24,8 @@ buildPythonPackage {
 
   inherit version;
 
-  # cudaPackages.tensorrt.src does not contain the wheel for python>=3.14.
-  disabled = pythonAtLeast "3.14";
+  # cudaPackages.tensorrt.src contains wheels for python 3.14 from TensorRT 11.1.
+  disabled = pythonAtLeast (if lib.versionOlder version "11.1" then "3.14" else "3.15");
 
   src =
     let
