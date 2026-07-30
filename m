From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/8] python3Packages.rlax: 0.1.8 -> 0.1.9
Date: Thu, 30 Jul 2026 12:23:52 +0000
Message-ID: <547383.patch.bcb743026129@nixpkgs.nixlore.dev>
In-Reply-To: <547383@nixpkgs.nixlore.dev>
References: <547383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547383/commits/bcb743026129c0d321d415c2f8253dd25149035f
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/google-deepmind/rlax/compare/v0.1.8...v0.1.9

Changelog: https://github.com/google-deepmind/rlax/releases/tag/v0.1.9
---
 pkgs/development/python-modules/rlax/default.nix | 10 ++--------
 1 file changed, 2 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/rlax/default.nix b/pkgs/development/python-modules/rlax/default.nix
index 45f634ca431f..a1c9fe332fe7 100644
--- a/pkgs/development/python-modules/rlax/default.nix
+++ b/pkgs/development/python-modules/rlax/default.nix
@@ -24,7 +24,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "rlax";
-  version = "0.1.8";
+  version = "0.1.9";
   pyproject = true;
   __structuredAttrs = true;
 
@@ -32,15 +32,9 @@ buildPythonPackage (finalAttrs: {
     owner = "google-deepmind";
     repo = "rlax";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-E/zYFd5bfx58FfA3uR7hzRAIs844QzJA8TZTwmwDByk=";
+    hash = "sha256-CDHoRY6QcgedudojID4Cxw7RWb/LCT5FvZ1dOVDWGMA=";
   };
 
-  # TypeError: clip() got an unexpected keyword argument 'a_min'
-  postPatch = ''
-    substituteInPlace rlax/_src/mpo_ops.py \
-      --replace-fail "a_min=" "min="
-  '';
-
   build-system = [
     flit-core
   ];
