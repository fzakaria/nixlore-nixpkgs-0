From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.beets: 2.12.0 -> 2.13.0
Date: Tue, 28 Jul 2026 10:11:31 +0000
Message-ID: <546614.patch.7454e3320ba8@nixpkgs.nixlore.dev>
In-Reply-To: <546614@nixpkgs.nixlore.dev>
References: <546614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546614/commits/7454e3320ba8644441c40d1893476fd4f3c23744
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/beetbox/beets/compare/v2.12.0...v2.13.0
---
 pkgs/development/python-modules/beets/default.nix | 10 ++++------
 1 file changed, 4 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/beets/default.nix b/pkgs/development/python-modules/beets/default.nix
index b4bb0db3c641..9210717f5384 100644
--- a/pkgs/development/python-modules/beets/default.nix
+++ b/pkgs/development/python-modules/beets/default.nix
@@ -30,8 +30,7 @@
   fetchFromGitHub,
 
   # build-system
-  poetry-core,
-  poetry-dynamic-versioning,
+  hatchling,
 
   # dependencies
   confuse,
@@ -115,20 +114,19 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "beets";
-  version = "2.12.0";
+  version = "2.13.0";
   src = fetchFromGitHub {
     owner = "beetbox";
     repo = "beets";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-u2qoZ0/qWq9YUcwbOpsqtIjX5BZ2z2wj00X59Pf+/fk=";
+    hash = "sha256-ezADHmpryyMcQA+ojPQQ74wA/LRfzN+Ygr6CknZhxBg=";
   };
   pyproject = true;
 
   patches = extraPatches;
 
   build-system = [
-    poetry-core
-    poetry-dynamic-versioning
+    hatchling
   ];
 
   dependencies = [
