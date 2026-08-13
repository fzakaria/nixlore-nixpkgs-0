From: "mulatta" <67085791+mulatta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.genome-collector: fix build
Date: Thu, 13 Aug 2026 10:18:52 +0000
Message-ID: <552235.patch.8286dcca48f9@nixpkgs.nixlore.dev>
In-Reply-To: <552235@nixpkgs.nixlore.dev>
References: <552235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552235/commits/8286dcca48f980f605641c5140fc67975cab105f
X-GitHub-Login: mulatta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../genome-collector/default.nix               | 18 ++++++++++++++----
 1 file changed, 14 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/genome-collector/default.nix b/pkgs/development/python-modules/genome-collector/default.nix
index 4af18d63fded..c36f1fa31bdb 100644
--- a/pkgs/development/python-modules/genome-collector/default.nix
+++ b/pkgs/development/python-modules/genome-collector/default.nix
@@ -5,19 +5,29 @@
   biopython,
   fetchPypi,
   proglog,
+  setuptools,
 }:
 
 buildPythonPackage rec {
-  pname = "genome_collector";
+  pname = "genome-collector";
   version = "0.1.6";
-  format = "setuptools";
+  pyproject = true;
 
   src = fetchPypi {
-    inherit pname version;
+    pname = "genome_collector";
+    inherit version;
     sha256 = "0023ihrz0waxbhq28xh1ymvk51ih882y9psg4glm6s9d1zmqvdph";
   };
 
-  propagatedBuildInputs = [
+  postPatch = ''
+    substituteInPlace setup.py \
+      --replace-fail "import ez_setup" "" \
+      --replace-fail "ez_setup.use_setuptools()" ""
+  '';
+
+  build-system = [ setuptools ];
+
+  dependencies = [
     appdirs
     biopython
     proglog
