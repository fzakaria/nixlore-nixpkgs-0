From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.checksumdir: fix build
Date: Sat, 01 Aug 2026 12:33:59 +0000
Message-ID: <548074.patch.a6a23415f007@nixpkgs.nixlore.dev>
In-Reply-To: <548074@nixpkgs.nixlore.dev>
References: <548074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548074/commits/a6a23415f0078e3ba2d70148522fc04153a834dc
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/checksumdir/default.nix | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/checksumdir/default.nix b/pkgs/development/python-modules/checksumdir/default.nix
index 4cb5989871d2..2d58e12fdf4d 100644
--- a/pkgs/development/python-modules/checksumdir/default.nix
+++ b/pkgs/development/python-modules/checksumdir/default.nix
@@ -4,7 +4,7 @@
   fetchFromGitHub,
 
   # build-system
-  setuptools,
+  poetry-core,
 }:
 
 buildPythonPackage (finalAttrs: {
@@ -20,8 +20,14 @@ buildPythonPackage (finalAttrs: {
     hash = "sha256-rOHRJAK+Or8bwAtzpbINdnEjK3WQcU+4sEZI91tMvAk=";
   };
 
+  # Upstream's pyproject.toml has no [build-system] table (PEP 517), so a source build falls back
+  # to setuptools and loses the version.
+  postPatch = ''
+    printf '\n[build-system]\nrequires = ["poetry-core"]\nbuild-backend = "poetry.core.masonry.api"\n' >> pyproject.toml
+  '';
+
   build-system = [
-    setuptools
+    poetry-core
   ];
 
   doCheck = false; # Package does not contain tests
