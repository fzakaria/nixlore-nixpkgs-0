From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.basiciw: migrate to pyproject
Date: Sat, 06 Jun 2026 08:10:54 +0000
Message-ID: <528702.patch.80b7c3dabd10@nixpkgs.nixlore.dev>
In-Reply-To: <528702@nixpkgs.nixlore.dev>
References: <528702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528702/commits/80b7c3dabd10d2006ee080dfd00227ba42d2bc25
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/basiciw/default.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/basiciw/default.nix b/pkgs/development/python-modules/basiciw/default.nix
index e21dcbfa9f61..7e67d1f38362 100644
--- a/pkgs/development/python-modules/basiciw/default.nix
+++ b/pkgs/development/python-modules/basiciw/default.nix
@@ -2,6 +2,7 @@
   lib,
   buildPythonPackage,
   fetchPypi,
+  setuptools,
   gcc,
   wirelesstools,
   isPyPy,
@@ -10,7 +11,7 @@
 buildPythonPackage rec {
   pname = "basiciw";
   version = "0.2.2";
-  format = "setuptools";
+  pyproject = true;
 
   disabled = isPyPy;
 
@@ -19,8 +20,10 @@ buildPythonPackage rec {
     sha256 = "1ajmflvvlkflrcmqmkrx0zaira84z8kv4ssb2jprfwvjh8vfkysb";
   };
 
+  build-system = [ setuptools ];
+
   buildInputs = [ gcc ];
-  propagatedBuildInputs = [ wirelesstools ];
+  dependencies = [ wirelesstools ];
 
   meta = {
     description = "Get info about wireless interfaces using libiw";
