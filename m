From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.pysmappee: migrate to pyproject
Date: Sat, 18 Jul 2026 21:57:48 +0000
Message-ID: <543337.patch.8cd6028f2b81@nixpkgs.nixlore.dev>
In-Reply-To: <543337@nixpkgs.nixlore.dev>
References: <543337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543337/commits/8cd6028f2b81137760286cda28bcc101e33ca4d0
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pysmappee/default.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pysmappee/default.nix b/pkgs/development/python-modules/pysmappee/default.nix
index d8e560c0dad1..25f928ecdf49 100644
--- a/pkgs/development/python-modules/pysmappee/default.nix
+++ b/pkgs/development/python-modules/pysmappee/default.nix
@@ -8,12 +8,13 @@
   requests,
   requests-oauthlib,
   schedule,
+  setuptools,
 }:
 
 buildPythonPackage rec {
   pname = "pysmappee";
   version = "0.2.29";
-  format = "setuptools";
+  pyproject = true;
 
   src = fetchFromGitHub {
     owner = "smappee";
@@ -22,7 +23,9 @@ buildPythonPackage rec {
     hash = "sha256-Ffi55FZsZUKDcS4qV46NpRK3VP6axzrL2BO+hYW7J9E=";
   };
 
-  propagatedBuildInputs = [
+  build-system = [ setuptools ];
+
+  dependencies = [
     cachetools
     paho-mqtt
     pytz
