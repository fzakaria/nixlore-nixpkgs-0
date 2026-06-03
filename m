From: "Timo Gottszky" <timogottszky+git@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] python3Packages.scp: migrate to pyproject
Date: Wed, 03 Jun 2026 07:58:22 +0000
Message-ID: <527468.patch.de382d6b2cdc@nixpkgs.nixlore.dev>
In-Reply-To: <527468@nixpkgs.nixlore.dev>
References: <527468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527468/commits/de382d6b2cdc9abe63961cec8cc237e1f9f4caa6
X-GitHub-Login: Ambossmann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/scp/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/scp/default.nix b/pkgs/development/python-modules/scp/default.nix
index b3873b670685..dc7f83f885ff 100644
--- a/pkgs/development/python-modules/scp/default.nix
+++ b/pkgs/development/python-modules/scp/default.nix
@@ -2,6 +2,7 @@
   lib,
   buildPythonPackage,
   fetchPypi,
+  setuptools,
   paramiko,
   python,
 }:
@@ -9,13 +10,15 @@
 buildPythonPackage rec {
   pname = "scp";
   version = "0.16.1";
-  format = "setuptools";
+  pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
     hash = "sha256-PysmC/m9TCtoV/aXodfo7cJvpWkoK3cCfoSd/h5IWAo=";
   };
 
+  build-system = [ setuptools ];
+
   propagatedBuildInputs = [ paramiko ];
 
   checkPhase = ''
