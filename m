From: "Anton Mosich" <anton@mosich.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.pelican: fix build
Date: Wed, 02 Dec 2026 11:27:23 +0000
Message-ID: <596561.patch.c66550fbae4b@nixpkgs.nixlore.dev>
In-Reply-To: <596561@nixpkgs.nixlore.dev>
References: <596561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596561/commits/c66550fbae4bb2f5f247bcc2d9dd09cb75190b4b
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit d6b4b9f9705fa72f293e1da9dfb33b54c280830e)
---
 pkgs/development/python-modules/pelican/default.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/development/python-modules/pelican/default.nix b/pkgs/development/python-modules/pelican/default.nix
index cbc0e084b606..aa11e694dbc5 100644
--- a/pkgs/development/python-modules/pelican/default.nix
+++ b/pkgs/development/python-modules/pelican/default.nix
@@ -2,6 +2,7 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
+  fetchpatch,
 
   # build-system
   pdm-backend,
@@ -51,6 +52,15 @@ buildPythonPackage (finalAttrs: {
     '';
   };
 
+  patches = [
+    # Fixes incompatibility with pandoc >= 3.10.1.
+    (fetchpatch {
+      name = "pelican-pandoc-3.x.patch";
+      url = "https://github.com/getpelican/pelican/commit/fe9cb7513700dd664e07f466fd9b85272ef2d09f.diff";
+      hash = "sha256-mECvTOpwLcD2VWH8N8YTvJOMncNHSxeG1v1XMZbfdnQ=";
+    })
+  ];
+
   postPatch = ''
     substituteInPlace pelican/tests/test_pelican.py \
       --replace-fail "\"git\"" "'${git}/bin/git'"
