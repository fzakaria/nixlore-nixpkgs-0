From: "Arnout Engelen" <arnout@bzzt.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/anki-sync-server: fix NixOS test
Date: Sun, 30 Nov 2025 10:30:22 +0000
Message-ID: <466524.patch.13388b380d69@nixpkgs.nixlore.dev>
In-Reply-To: <466524@nixpkgs.nixlore.dev>
References: <466524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466524/commits/13388b380d694208369a1cd3d13577f8dd3056f1
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 6ad70c17467a2ab1c242d73589bef2341bfd2ef0)
---
 nixos/tests/anki-sync-server.nix | 18 ++++++++++++++----
 1 file changed, 14 insertions(+), 4 deletions(-)

diff --git a/nixos/tests/anki-sync-server.nix b/nixos/tests/anki-sync-server.nix
index 07794db35b09..014e876fa5ec 100644
--- a/nixos/tests/anki-sync-server.nix
+++ b/nixos/tests/anki-sync-server.nix
@@ -4,11 +4,21 @@ let
     #!${pkgs.python3}/bin/python
 
     import sys
+    import os
 
-    # get site paths from anki itself
-    from runpy import run_path
-    run_path("${pkgs.anki}/bin/.anki-wrapped")
-    import anki
+    # anki is built with buildPythonApplication.
+    # anki.lib is not a 'proper' python library, meaning it
+    # is not recognized in 'withPackages' (due to hasPythonModule in
+    # https://github.com/NixOS/nixpkgs/blob/7ef35a9f3abb638647d68b10cccae549094b8054/pkgs/development/interpreters/python/python-packages-base.nix#L89
+    # and contains the collection of all python libraries used
+    # by anki rather than just the anki itself.
+    anki_libs = "${pkgs.anki.lib}/${pkgs.python3.sitePackages}"
+    if not os.path.isdir(anki_libs):
+      print(f"'{anki_libs}' not found, possible python version mismatch")
+      exit(1)
+    sys.path.append(anki_libs)
+
+    import anki.collection
 
     col = anki.collection.Collection('test_collection')
     endpoint = 'http://localhost:27701'
