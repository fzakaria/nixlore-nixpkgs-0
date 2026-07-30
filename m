From: "Bruno BELANYI" <bruno@belanyi.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.free-proxy: remove pip-chill dep
Date: Thu, 30 Jul 2026 12:56:23 +0000
Message-ID: <547394.patch.ace496d15072@nixpkgs.nixlore.dev>
In-Reply-To: <547394@nixpkgs.nixlore.dev>
References: <547394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547394/commits/ace496d1507235d33090739585057f8bd793a16b
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It is never imported anywhere in the repository.

I think the maintainer added a dev dependency to their requirements.
---
 pkgs/development/python-modules/free-proxy/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/free-proxy/default.nix b/pkgs/development/python-modules/free-proxy/default.nix
index e25df4a09a65..801128e340a6 100644
--- a/pkgs/development/python-modules/free-proxy/default.nix
+++ b/pkgs/development/python-modules/free-proxy/default.nix
@@ -3,7 +3,6 @@
   fetchFromGitHub,
   buildPythonPackage,
   setuptools,
-  pip-chill,
   lxml,
   requests,
 }:
@@ -23,11 +22,14 @@ buildPythonPackage rec {
   build-system = [ setuptools ];
 
   dependencies = [
-    pip-chill
     lxml
     requests
   ];
 
+  pythonRemoveDeps = [
+    "pip-chill"
+  ];
+
   meta = {
     description = "Free proxy scraper written in python";
     homepage = "https://github.com/jundymek/free-proxy";
