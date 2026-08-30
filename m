From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.surt: migrate to pyproject
Date: Sun, 30 Aug 2026 10:44:46 +0000
Message-ID: <557975.patch.6a52dc6318f0@nixpkgs.nixlore.dev>
In-Reply-To: <557975@nixpkgs.nixlore.dev>
References: <557975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557975/commits/6a52dc6318f0205227c062680fda1c1911e41f04
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As part of https://github.com/NixOS/nixpkgs/issues/515974
---
 pkgs/development/python-modules/surt/default.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/surt/default.nix b/pkgs/development/python-modules/surt/default.nix
index 89bc930df559..036e5be9498c 100644
--- a/pkgs/development/python-modules/surt/default.nix
+++ b/pkgs/development/python-modules/surt/default.nix
@@ -2,6 +2,7 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
+  setuptools,
   pytestCheckHook,
   six,
   tldextract,
@@ -10,7 +11,7 @@
 buildPythonPackage {
   pname = "surt";
   version = "0.3.1";
-  format = "setuptools";
+  pyproject = true;
 
   src = fetchFromGitHub {
     owner = "internetarchive";
@@ -21,7 +22,9 @@ buildPythonPackage {
     hash = "sha256-pSMNpFfq2V0ANWNFPcb1DwPHccbfddo9P4xZ+ghwbz4=";
   };
 
-  propagatedBuildInputs = [
+  build-system = [ setuptools ];
+
+  dependencies = [
     six
     tldextract
   ];
