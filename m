From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.aiobroadlink: migrate to pyproject
Date: Wed, 27 May 2026 21:21:25 +0000
Message-ID: <525018.patch.ee01efe82d13@nixpkgs.nixlore.dev>
In-Reply-To: <525018@nixpkgs.nixlore.dev>
References: <525018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525018/commits/ee01efe82d13e58de38264e68cd05c725de6c10c
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/aiobroadlink/default.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/aiobroadlink/default.nix b/pkgs/development/python-modules/aiobroadlink/default.nix
index 6591c76a5c15..b2d5d62d60ac 100644
--- a/pkgs/development/python-modules/aiobroadlink/default.nix
+++ b/pkgs/development/python-modules/aiobroadlink/default.nix
@@ -3,19 +3,22 @@
   buildPythonPackage,
   cryptography,
   fetchPypi,
+  setuptools,
 }:
 
 buildPythonPackage rec {
   pname = "aiobroadlink";
   version = "0.1.3";
-  format = "setuptools";
+  pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
     hash = "sha256-uTUtDhL9VtWZE+Y6ZJY4prmlE+Yh2UrCg5+eSyAQzMk=";
   };
 
-  propagatedBuildInputs = [ cryptography ];
+  build-system = [ setuptools ];
+
+  dependencies = [ cryptography ];
 
   # Project has no tests
   doCheck = false;
