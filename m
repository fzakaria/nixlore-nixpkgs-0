From: "Kevin Amado" <kamadorueda@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/21] python3Packages.pybbox: fix updateScript
Date: Tue, 10 Nov 2026 05:35:21 +0000
Message-ID: <585926.patch.327973cd2c22@nixpkgs.nixlore.dev>
In-Reply-To: <585926@nixpkgs.nixlore.dev>
References: <585926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585926/commits/327973cd2c22ff373e1858f7822907599c99e51e
X-GitHub-Login: kamadorueda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code
---
 pkgs/development/python-modules/pybbox/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/python-modules/pybbox/default.nix b/pkgs/development/python-modules/pybbox/default.nix
index d8ed3794d97c..425fca8547b2 100644
--- a/pkgs/development/python-modules/pybbox/default.nix
+++ b/pkgs/development/python-modules/pybbox/default.nix
@@ -3,6 +3,7 @@
   buildPythonPackage,
   fetchFromGitHub,
   netaddr,
+  nix-update-script,
   requests,
 }:
 
@@ -28,6 +29,9 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "pybbox" ];
 
+  # The only upstream releases are alphas
+  passthru.updateScript = nix-update-script { extraArgs = [ "--version=unstable" ]; };
+
   meta = {
     description = "Python library for the Bouygues BBox Routeur API";
     homepage = "https://github.com/HydrelioxGitHub/pybbox";
