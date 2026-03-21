From: "Tom Hunze" <dev@thunze.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] python3Packages.importmagic: fetch `src` from GitHub
Date: Sat, 21 Mar 2026 18:16:17 +0000
Message-ID: <502009.patch.338c3cb3eadd@nixpkgs.nixlore.dev>
In-Reply-To: <502009@nixpkgs.nixlore.dev>
References: <502009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502009/commits/338c3cb3eadddfe5513d39b3c607a7319f15e206
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/importmagic/default.nix | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/importmagic/default.nix b/pkgs/development/python-modules/importmagic/default.nix
index 591e868c2fa4..895aeae4a006 100644
--- a/pkgs/development/python-modules/importmagic/default.nix
+++ b/pkgs/development/python-modules/importmagic/default.nix
@@ -1,7 +1,7 @@
 {
   lib,
   buildPythonPackage,
-  fetchPypi,
+  fetchFromGitHub,
   hatchling,
   pytestCheckHook,
 }:
@@ -11,9 +11,11 @@ buildPythonPackage rec {
   version = "0.2.0";
   pyproject = true;
 
-  src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-O25fBjkVMJHzdJpBtx7ifiNOGkkc929hGu8Q220Uoso=";
+  src = fetchFromGitHub {
+    owner = "alecthomas";
+    repo = "importmagic";
+    tag = version;
+    hash = "sha256-776HbSRl5hIrSyIyIF7jnNAJF41QzdjXe0vDaKwlCnc=";
   };
 
   build-system = [ hatchling ];
