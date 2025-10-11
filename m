From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python313Package.pydy: 0.7.1 -> 0.8.0
Date: Sat, 11 Oct 2025 17:29:54 +0000
Message-ID: <451067.patch.4bf72dfbdb81@nixpkgs.nixlore.dev>
In-Reply-To: <451067@nixpkgs.nixlore.dev>
References: <451067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451067/commits/4bf72dfbdb81a5832282f57b34d0325c8e98c803
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pydy/default.nix            | 18 ++----------------
 1 file changed, 2 insertions(+), 16 deletions(-)

diff --git a/pkgs/development/python-modules/pydy/default.nix b/pkgs/development/python-modules/pydy/default.nix
index f7ee6980978b..67666c4fb32d 100644
--- a/pkgs/development/python-modules/pydy/default.nix
+++ b/pkgs/development/python-modules/pydy/default.nix
@@ -8,35 +8,21 @@
   setuptools,
   pytestCheckHook,
   cython,
-  fetchpatch2,
   nix-update-script,
 }:
 
 buildPythonPackage rec {
   pname = "pydy";
-  version = "0.7.1";
+  version = "0.8.0";
   pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-aaRinJMGR8v/OVkeSp1hA4+QLOrmDWq50wvA6b/suvk=";
+    hash = "sha256-G3iqMzy/W3ctz/c4T3LqYyTTMVbly1GMkmMLi96mzMc=";
   };
 
   build-system = [ setuptools ];
 
-  patches = [
-    # Migrate tests to pytest
-    (fetchpatch2 {
-      url = "https://github.com/pydy/pydy/commit/e679638fecf80def25f5ed20f01c49c5d931e4d8.patch?full_index=1";
-      hash = "sha256-wJmYkyc5Yh0152OyNL5ZbZJxmpX7C65Hqrms4gm3zt0=";
-      excludes = [
-        ".github/workflows/oldest.yml"
-        ".github/workflows/tests.yml"
-        "bin/test"
-      ];
-    })
-  ];
-
   dependencies = [
     numpy
     scipy
