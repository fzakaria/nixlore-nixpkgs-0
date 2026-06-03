From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] python3Packages.autograd-gamma: migrate to pyproject
Date: Wed, 03 Jun 2026 15:00:45 +0000
Message-ID: <527610.patch.bb19908de069@nixpkgs.nixlore.dev>
In-Reply-To: <527610@nixpkgs.nixlore.dev>
References: <527610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527610/commits/bb19908de069d14b8d0f7519b5f3a4d13304d20e
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/autograd-gamma/default.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/autograd-gamma/default.nix b/pkgs/development/python-modules/autograd-gamma/default.nix
index 0e38848d6f7d..721896a7ebc0 100644
--- a/pkgs/development/python-modules/autograd-gamma/default.nix
+++ b/pkgs/development/python-modules/autograd-gamma/default.nix
@@ -5,12 +5,13 @@
   pytestCheckHook,
   autograd,
   scipy,
+  setuptools,
 }:
 
 buildPythonPackage rec {
   pname = "autograd-gamma";
   version = "0.4.3";
-  format = "setuptools";
+  pyproject = true;
 
   src = fetchFromGitHub {
     owner = "CamDavidsonPilon";
@@ -19,7 +20,9 @@ buildPythonPackage rec {
     sha256 = "0v03gly5k3a1hzb54zpw6409m3riak49qd27hkq2f66ai42ivqz2";
   };
 
-  propagatedBuildInputs = [
+  build-system = [ setuptools ];
+
+  dependencies = [
     autograd
     scipy
   ];
