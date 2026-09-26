From: "Eric Berquist" <eric.berquist@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.inline-snapshot: 0.34.2 -> 0.35.4
Date: Sat, 26 Sep 2026 22:59:42 +0000
Message-ID: <567267.patch.adb35a7f7252@nixpkgs.nixlore.dev>
In-Reply-To: <567267@nixpkgs.nixlore.dev>
References: <567267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567267/commits/adb35a7f7252a74e60bd6c134644d5486ffcba92
X-GitHub-Login: berquist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/inline-snapshot/default.nix           | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/inline-snapshot/default.nix b/pkgs/development/python-modules/inline-snapshot/default.nix
index fd694d13f53d..42a64e816502 100644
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
@@ -67,6 +67,11 @@ buildPythonPackage rec {
     "tests/test_typing.py"
   ];
 
+  disabledTests = [
+    # Docs snapshots depend on the exact black, pytest, and rich versions
+    "test_docs"
+  ];
+
   meta = {
     description = "Create and update inline snapshots in Python tests";
     homepage = "https://github.com/15r10nk/inline-snapshot/";
