From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] python3Packages.linode-api4: use pyprojectVersionPatchHook
Date: Tue, 21 Jul 2026 20:37:33 +0000
Message-ID: <544334.patch.e679b2391722@nixpkgs.nixlore.dev>
In-Reply-To: <544334@nixpkgs.nixlore.dev>
References: <544334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544334/commits/e679b23917221b7162f68fca3b823f7654867008
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/linode-api4/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/python-modules/linode-api4/default.nix b/pkgs/development/python-modules/linode-api4/default.nix
index 153d1d207cf8..602a16888bdf 100644
--- a/pkgs/development/python-modules/linode-api4/default.nix
+++ b/pkgs/development/python-modules/linode-api4/default.nix
@@ -7,6 +7,7 @@
   mock,
   nix-update-script,
   polling,
+  pyprojectVersionPatchHook,
   pytestCheckHook,
   requests,
   setuptools,
@@ -16,6 +17,7 @@ buildPythonPackage (finalAttrs: {
   pname = "linode-api4";
   version = "5.45.0";
   pyproject = true;
+
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
@@ -27,6 +29,8 @@ buildPythonPackage (finalAttrs: {
 
   build-system = [ setuptools ];
 
+  nativeBuildInputs = [ pyprojectVersionPatchHook ];
+
   dependencies = [
     deprecated
     polling
