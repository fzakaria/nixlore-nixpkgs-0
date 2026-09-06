From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.timelib: migrate to pyproject
Date: Sun, 06 Sep 2026 13:53:14 +0000
Message-ID: <560553.patch.035045e0434a@nixpkgs.nixlore.dev>
In-Reply-To: <560553@nixpkgs.nixlore.dev>
References: <560553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560553/commits/035045e0434aba5ee524b9bdb031185bd0d88ece
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As part of https://github.com/NixOS/nixpkgs/issues/515974
---
 pkgs/development/python-modules/timelib/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/timelib/default.nix b/pkgs/development/python-modules/timelib/default.nix
index 7f887f245ead..5f63e172ce97 100644
--- a/pkgs/development/python-modules/timelib/default.nix
+++ b/pkgs/development/python-modules/timelib/default.nix
@@ -3,18 +3,21 @@
   buildPythonPackage,
   cython,
   fetchPypi,
+  setuptools,
 }:
 
 buildPythonPackage rec {
   pname = "timelib";
   version = "0.3.0";
-  format = "setuptools";
+  pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
     hash = "sha256-0bInBlVxhuYFjaiLoPhYN0AbKuneFX9ZNT3JeNglGHo=";
   };
 
+  build-system = [ setuptools ];
+
   nativeBuildInputs = [ cython ];
 
   meta = {
