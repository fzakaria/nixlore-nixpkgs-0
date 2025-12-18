From: "Kirill Radzikhovskyy" <kirillrdy@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.filelock: fix TOCTOU symlink vulnerability
Date: Thu, 18 Dec 2025 00:14:14 +0000
Message-ID: <471844.patch.04fdb8505ba9@nixpkgs.nixlore.dev>
In-Reply-To: <471844@nixpkgs.nixlore.dev>
References: <471844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471844/commits/04fdb8505ba91900097719b2a951b9cabf2acf59
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/filelock/default.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/development/python-modules/filelock/default.nix b/pkgs/development/python-modules/filelock/default.nix
index 2b7c7bdfa8ac..c3f9dfda2279 100644
--- a/pkgs/development/python-modules/filelock/default.nix
+++ b/pkgs/development/python-modules/filelock/default.nix
@@ -2,6 +2,7 @@
   lib,
   buildPythonPackage,
   fetchPypi,
+  fetchpatch,
   hatch-vcs,
   hatchling,
   pytest-asyncio,
@@ -22,6 +23,15 @@ buildPythonPackage rec {
     hash = "sha256-rbyI6ruZ0v7IycGyKbFx8Yr6ZVQAFz3cZT1dAVAfufI=";
   };
 
+  patches = [
+    # Fix TOCTOU symlink vulnerability in lock file creation
+    # https://github.com/tox-dev/filelock/commit/4724d7f8c3393ec1f048c93933e6e3e6ec321f0e
+    (fetchpatch {
+      url = "https://github.com/tox-dev/filelock/commit/4724d7f8c3393ec1f048c93933e6e3e6ec321f0e.patch";
+      hash = "sha256-c46m/2f5KKhJ9zYlFauqZm64dCYU3Rivib6zIyt3EFM=";
+    })
+  ];
+
   build-system = [
     hatch-vcs
     hatchling
