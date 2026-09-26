From: "Eric Berquist" <eric.berquist@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.inline-snapshot: 0.34.2 -> 0.35.4
Date: Sat, 26 Sep 2026 23:14:59 +0000
Message-ID: <567274.patch.3bdf5ef71916@nixpkgs.nixlore.dev>
In-Reply-To: <567274@nixpkgs.nixlore.dev>
References: <567274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567274/commits/3bdf5ef71916f594e50a72b3333a1af624f4d747
X-GitHub-Login: berquist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/inline-snapshot/default.nix           | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/inline-snapshot/default.nix b/pkgs/development/python-modules/inline-snapshot/default.nix
index 4997f6756729..1a06a87c842d 100644
--- a/pkgs/development/python-modules/inline-snapshot/default.nix
+++ b/pkgs/development/python-modules/inline-snapshot/default.nix
@@ -21,14 +21,14 @@
 
 buildPythonPackage rec {
   pname = "inline-snapshot";
-  version = "0.34.2";
+  version = "0.35.4";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "15r10nk";
     repo = "inline-snapshot";
     tag = version;
-    hash = "sha256-4Uvc925/6RxJRHjP3SZaB7T+gqky5KlL9agHy/14Jd0=";
+    hash = "sha256-IgGnh96Xu6790UyqEv/S8CxSXCt12FeZH8gYAPUTzN4=";
   };
 
   build-system = [ hatchling ];
@@ -69,6 +69,11 @@ buildPythonPackage rec {
     "tests/test_docs.py"
   ];
 
+  disabledTests = [
+    # Docs snapshots depend on the exact black, pytest, and rich versions
+    "test_docs"
+  ];
+
   meta = {
     description = "Create and update inline snapshots in Python tests";
     homepage = "https://github.com/15r10nk/inline-snapshot/";
