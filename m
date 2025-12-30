From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] python3Packages.chalice: disable on python 3.14
Date: Tue, 30 Dec 2025 21:45:41 +0000
Message-ID: <475421.patch.32754d23c1a4@nixpkgs.nixlore.dev>
In-Reply-To: <475421@nixpkgs.nixlore.dev>
References: <475421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475421/commits/32754d23c1a483ed135746c5982f3a8dfe95c168
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/chalice/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/chalice/default.nix b/pkgs/development/python-modules/chalice/default.nix
index a8775fe1048e..e949afd1320a 100644
--- a/pkgs/development/python-modules/chalice/default.nix
+++ b/pkgs/development/python-modules/chalice/default.nix
@@ -2,6 +2,7 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
+  pythonAtLeast,
 
   # build-system
   setuptools,
@@ -27,6 +28,8 @@ buildPythonPackage rec {
   version = "1.32.0";
   pyproject = true;
 
+  disabled = pythonAtLeast "3.14";
+
   src = fetchFromGitHub {
     owner = "aws";
     repo = "chalice";
