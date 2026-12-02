From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/9] [BAD] python3Packages.pyelftools: allow binary blobs for tests (and readelf...)
Date: Wed, 02 Dec 2026 11:33:43 +0000
Message-ID: <596565.patch.724c49fe439a@nixpkgs.nixlore.dev>
In-Reply-To: <596565@nixpkgs.nixlore.dev>
References: <596565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596565/commits/724c49fe439a4fe3cae2df219309d75b97b03db6
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261202113343.ae7unPSy4JbJ8rWOfppsFNscDQF-EUMC0Cc4g4QJ1SY@z>

---
 pkgs/development/python-modules/pyelftools/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/python-modules/pyelftools/default.nix b/pkgs/development/python-modules/pyelftools/default.nix
index e37e87140255..6f7674f05b50 100644
--- a/pkgs/development/python-modules/pyelftools/default.nix
+++ b/pkgs/development/python-modules/pyelftools/default.nix
@@ -5,6 +5,7 @@
   fetchFromGitHub,
   python,
   setuptools,
+  binutils,
 }:
 
 buildPythonPackage rec {
@@ -23,6 +24,11 @@ buildPythonPackage rec {
 
   doCheck = stdenv.hostPlatform.system == "x86_64-linux" && stdenv.hostPlatform.isGnu;
 
+  allowBinaryBlobPaths = [
+    "test/testfiles_for*"
+    "test/external_tools/readelf" # BAD
+  ];
+
   checkPhase = ''
     patchelf --set-interpreter "$(cat $NIX_CC/nix-support/dynamic-linker)" test/external_tools/readelf
     ${python.interpreter} test/run_all_unittests.py
