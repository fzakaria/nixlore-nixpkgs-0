From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] python3Packages.pygrok: migrate to pyproject
Date: Sun, 02 Aug 2026 21:59:45 +0000
Message-ID: <548593.patch.2569e12f6ecf@nixpkgs.nixlore.dev>
In-Reply-To: <548593@nixpkgs.nixlore.dev>
References: <548593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548593/commits/2569e12f6ecf59734b05da6b964f687162b091be
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pygrok/default.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pygrok/default.nix b/pkgs/development/python-modules/pygrok/default.nix
index 13e2428c3f35..3509ee7ed655 100644
--- a/pkgs/development/python-modules/pygrok/default.nix
+++ b/pkgs/development/python-modules/pygrok/default.nix
@@ -4,12 +4,13 @@
   fetchFromGitHub,
   regex,
   pytest,
+  setuptools,
 }:
 
 buildPythonPackage rec {
   pname = "pygrok";
   version = "1.0.0";
-  format = "setuptools";
+  pyproject = true;
 
   src = fetchFromGitHub {
     owner = "garyelephant";
@@ -18,7 +19,9 @@ buildPythonPackage rec {
     sha256 = "07487rcmv74srnchh60jp0vg46g086qmpkaj8gxqhp9rj47r1s4m";
   };
 
-  propagatedBuildInputs = [ regex ];
+  build-system = [ setuptools ];
+
+  dependencies = [ regex ];
 
   nativeCheckInputs = [ pytest ];
   checkPhase = ''
