From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python313Packages.btest: add missing multiprocess
Date: Sun, 24 Aug 2025 02:15:02 +0000
Message-ID: <436337.patch.bc6ffc09997b@nixpkgs.nixlore.dev>
In-Reply-To: <436337@nixpkgs.nixlore.dev>
References: <436337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436337/commits/bc6ffc09997b4c16719eda1bf4398ea8482adb67
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/btest/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/btest/default.nix b/pkgs/development/python-modules/btest/default.nix
index 44a510dc8895..61c4c29b765f 100644
--- a/pkgs/development/python-modules/btest/default.nix
+++ b/pkgs/development/python-modules/btest/default.nix
@@ -2,6 +2,7 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
+  multiprocess,
   pythonOlder,
   setuptools,
 }:
@@ -22,6 +23,8 @@ buildPythonPackage rec {
 
   build-system = [ setuptools ];
 
+  dependencies = [ multiprocess ];
+
   # No tests available and no module to import
   doCheck = false;
 
