From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.deeptoolsintervals: migrate to pyproject
Date: Mon, 07 Sep 2026 11:59:36 +0000
Message-ID: <560863.patch.eb2f873b1403@nixpkgs.nixlore.dev>
In-Reply-To: <560863@nixpkgs.nixlore.dev>
References: <560863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560863/commits/eb2f873b1403743a0dfe7658984b3f62e8d1a0c4
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As part of https://github.com/NixOS/nixpkgs/issues/515974
---
 .../python-modules/deeptoolsintervals/default.nix            | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/deeptoolsintervals/default.nix b/pkgs/development/python-modules/deeptoolsintervals/default.nix
index 27cafe9c3a64..9a3889e17831 100644
--- a/pkgs/development/python-modules/deeptoolsintervals/default.nix
+++ b/pkgs/development/python-modules/deeptoolsintervals/default.nix
@@ -2,6 +2,7 @@
   lib,
   buildPythonPackage,
   fetchPypi,
+  setuptools,
   pytest,
   zlib,
   xz,
@@ -10,13 +11,15 @@
 buildPythonPackage rec {
   pname = "deeptoolsintervals";
   version = "0.1.9";
-  format = "setuptools";
+  pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
     sha256 = "1xnl80nblysj6dylj4683wgrfa425rkx4dp5k65hvwdns9pw753x";
   };
 
+  build-system = [ setuptools ];
+
   buildInputs = [
     zlib
     xz
