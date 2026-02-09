From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.acunetix: modernize derivation with PEP517
Date: Mon, 09 Feb 2026 02:07:02 +0000
Message-ID: <488554.patch.9326ae7cd6df@nixpkgs.nixlore.dev>
In-Reply-To: <488554@nixpkgs.nixlore.dev>
References: <488554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488554/commits/9326ae7cd6df5c2a32d2a36c0a2e248675b41860
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/acunetix/default.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/acunetix/default.nix b/pkgs/development/python-modules/acunetix/default.nix
index 9d72f39efe37..f8a464853bc1 100644
--- a/pkgs/development/python-modules/acunetix/default.nix
+++ b/pkgs/development/python-modules/acunetix/default.nix
@@ -4,12 +4,13 @@
   buildPythonPackage,
   fetchFromGitHub,
   requests,
+  setuptools,
 }:
 
 buildPythonPackage {
   pname = "acunetix";
   version = "0.0.7";
-  format = "setuptools";
+  pyproject = true;
 
   src = fetchFromGitHub {
     owner = "hikariatama";
@@ -19,7 +20,9 @@ buildPythonPackage {
     hash = "sha256-ycdCz8CNSP0USxv657jf6Vz4iF//reCeO2tG+und86A=";
   };
 
-  propagatedBuildInputs = [
+  build-system = [ setuptools ];
+
+  dependencies = [
     aiofiles
     requests
   ];
