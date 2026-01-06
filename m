From: "Justin Chen" <42143810+StarryReverie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.beets-alternatives: 0.13.4 -> 0.14.0
Date: Tue, 06 Jan 2026 15:43:05 +0000
Message-ID: <477474.patch.25c349fc68bb@nixpkgs.nixlore.dev>
In-Reply-To: <477474@nixpkgs.nixlore.dev>
References: <477474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477474/commits/25c349fc68bb29e343e4a2867a0d5b4545959861
X-GitHub-Login: StarryReverie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../beets-alternatives/default.nix            | 19 ++++---------------
 1 file changed, 4 insertions(+), 15 deletions(-)

diff --git a/pkgs/development/python-modules/beets-alternatives/default.nix b/pkgs/development/python-modules/beets-alternatives/default.nix
index 29051861646a..3cfc70696255 100644
--- a/pkgs/development/python-modules/beets-alternatives/default.nix
+++ b/pkgs/development/python-modules/beets-alternatives/default.nix
@@ -5,7 +5,7 @@
   buildPythonPackage,
 
   # build-system
-  poetry-core,
+  hatchling,
 
   # nativeBuildInputs
   beets-minimal,
@@ -22,29 +22,18 @@
 
 buildPythonPackage rec {
   pname = "beets-alternatives";
-  version = "0.13.4";
+  version = "0.14.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     repo = "beets-alternatives";
     owner = "geigerzaehler";
     tag = "v${version}";
-    hash = "sha256-jGHRoBBXqJq0r/Gbp7gkuaEFPVMGE6cqQRi84AHTXxQ=";
+    hash = "sha256-leZYXf6Oo/jAKbnJbP+rTnuRsh9P1BQXYAbthMNT60A=";
   };
 
-  patches = [
-    # Fixes build failure by ignoring DeprecationWarning during tests.
-    (fetchpatch {
-      url = "https://github.com/geigerzaehler/beets-alternatives/commit/3c15515edfe62d5d6c8f3fb729bf3dcef41c1ffa.patch";
-      hash = "sha256-gZXftDI5PXJ0c65Z1HLABJ2SlDnXU78xxIEt7IGp8RQ=";
-      excludes = [
-        "poetry.lock"
-      ];
-    })
-  ];
-
   build-system = [
-    poetry-core
+    hatchling
   ];
 
   nativeBuildInputs = [
