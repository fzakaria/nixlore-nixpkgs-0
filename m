From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python313Packages.bjoern: modernize
Date: Sun, 24 Aug 2025 01:02:44 +0000
Message-ID: <436323.patch.685ee6c82177@nixpkgs.nixlore.dev>
In-Reply-To: <436323@nixpkgs.nixlore.dev>
References: <436323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436323/commits/685ee6c821777b2ca9e786f2e226498192f668dd
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/bjoern/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/bjoern/default.nix b/pkgs/development/python-modules/bjoern/default.nix
index ae4de2f37c9c..f6fb503578e9 100644
--- a/pkgs/development/python-modules/bjoern/default.nix
+++ b/pkgs/development/python-modules/bjoern/default.nix
@@ -4,12 +4,13 @@
   fetchFromGitHub,
   libev,
   python,
+  setuptools,
 }:
 
 buildPythonPackage rec {
   pname = "bjoern";
   version = "3.2.2";
-  format = "setuptools";
+  pyproject = true;
 
   src = fetchFromGitHub {
     owner = "jonashaag";
@@ -19,6 +20,8 @@ buildPythonPackage rec {
     fetchSubmodules = true; # fetch http-parser and statsd-c-client submodules
   };
 
+  build-system = [ setuptools ];
+
   buildInputs = [ libev ];
 
   checkPhase = ''
