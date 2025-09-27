From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.misoc: modernize
Date: Sat, 27 Sep 2025 12:57:56 +0000
Message-ID: <446634.patch.79a84bef4ece@nixpkgs.nixlore.dev>
In-Reply-To: <446634@nixpkgs.nixlore.dev>
References: <446634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446634/commits/79a84bef4ece25895428fa7984ead137d7fbeb47
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Make version attribute conform to Nixpkgs' rules.
- Use categories in inputs.
---
 pkgs/development/python-modules/misoc/default.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/misoc/default.nix b/pkgs/development/python-modules/misoc/default.nix
index e573760769be..1bb8b11a67fd 100644
--- a/pkgs/development/python-modules/misoc/default.nix
+++ b/pkgs/development/python-modules/misoc/default.nix
@@ -2,16 +2,20 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
+
+  # dependencies
   pyserial,
   asyncserial,
   jinja2,
   migen,
+
+  # tests
   numpy,
 }:
 
 buildPythonPackage {
   pname = "misoc";
-  version = "0-unstable-2024-05-14";
+  version = "0.12-unstable-2024-05-14";
   format = "setuptools";
 
   src = fetchFromGitHub {
@@ -21,7 +25,7 @@ buildPythonPackage {
     hash = "sha256-zZ9LnUwvTvBL9iNFfmNTklQnd0I4PmV0BApMSblTnc0=";
   };
 
-  propagatedBuildInputs = [
+  dependencies = [
     pyserial
     asyncserial
     jinja2
