From: "Anthony Roussel" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 24/44] python3Packages.pyeclib: use finalAttrs
Date: Thu, 29 Oct 2026 07:39:19 +0000
Message-ID: <580416.patch.a94c02de0d6c@nixpkgs.nixlore.dev>
In-Reply-To: <580416@nixpkgs.nixlore.dev>
References: <580416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580416/commits/a94c02de0d6c5dcb41c1d3476cfd97b6e16cd8d4
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyeclib/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/pyeclib/default.nix b/pkgs/development/python-modules/pyeclib/default.nix
index 89502c642dcd..9db94feb3e0d 100644
--- a/pkgs/development/python-modules/pyeclib/default.nix
+++ b/pkgs/development/python-modules/pyeclib/default.nix
@@ -7,7 +7,7 @@
   setuptools,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "pyeclib";
   version = "1.8.0";
   pyproject = true;
@@ -15,7 +15,7 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "openstack";
     repo = "pyeclib";
-    tag = version;
+    tag = finalAttrs.version;
     hash = "sha256-v7pkV5s10AxU+vgp+gcQF8lJmm6yzDwkqunWuT0zU4c=";
   };
 
@@ -43,4 +43,4 @@ buildPythonPackage rec {
     mainProgram = "pyeclib-backend";
     teams = [ lib.teams.openstack ];
   };
-}
+})
