From: "MidAutumnMoon" <me@418.im>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.discid: use pyproject to fix build failure
Date: Sat, 23 Aug 2025 09:10:31 +0000
Message-ID: <436132.patch.2f68ce7bfc24@nixpkgs.nixlore.dev>
In-Reply-To: <436132@nixpkgs.nixlore.dev>
References: <436132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436132/commits/2f68ce7bfc24b55c7e7ee6ed95bde6e19692ebfe
X-GitHub-Login: MidAutumnMoon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/discid/default.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/discid/default.nix b/pkgs/development/python-modules/discid/default.nix
index 75439108a15b..e2cfa9a0670b 100644
--- a/pkgs/development/python-modules/discid/default.nix
+++ b/pkgs/development/python-modules/discid/default.nix
@@ -4,18 +4,23 @@
   libdiscid,
   buildPythonPackage,
   fetchPypi,
+  setuptools,
 }:
 
 buildPythonPackage rec {
   pname = "discid";
   version = "1.3.0";
-  format = "setuptools";
+  pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
     sha256 = "sha256-cWChIRrD1qbYIT+4jdPXPjKr5eATNqWkyYWwgql9QzU=";
   };
 
+  build-system = [
+    setuptools
+  ];
+
   patchPhase =
     let
       extension = stdenv.hostPlatform.extensions.sharedLibrary;
