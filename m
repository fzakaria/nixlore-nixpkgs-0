From: "tioan" <mail@tioan.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.json-tricks: fix pandas 3 compatibility
Date: Sun, 29 Nov 2026 22:53:42 +0000
Message-ID: <595268.patch.1da2c5e7f94d@nixpkgs.nixlore.dev>
In-Reply-To: <595268@nixpkgs.nixlore.dev>
References: <595268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595268/commits/1da2c5e7f94d4c1df77a4f24bf8d48230f2ae411
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Sonnet 5.5)
(cherry picked from commit 5be95e732db9199bfd92491d2a1939ae3d0106c0)
---
 .../python-modules/json-tricks/default.nix            | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/pkgs/development/python-modules/json-tricks/default.nix b/pkgs/development/python-modules/json-tricks/default.nix
index d367d830ee83..da35c03a77fc 100644
--- a/pkgs/development/python-modules/json-tricks/default.nix
+++ b/pkgs/development/python-modules/json-tricks/default.nix
@@ -1,6 +1,7 @@
 {
   lib,
   fetchFromGitHub,
+  fetchpatch2,
   buildPythonPackage,
   pytest7CheckHook,
   numpy,
@@ -20,6 +21,16 @@ buildPythonPackage rec {
     hash = "sha256-xddMc4PvVI+mqB3eeVqECZmdeSKAURsdbOnUAXahqM0=";
   };
 
+  patches = [
+    # pandas 3 support, merged upstream but not yet released
+    # https://github.com/mverleg/pyjson_tricks/pull/113
+    (fetchpatch2 {
+      name = "pandas-3-support.patch";
+      url = "https://github.com/mverleg/pyjson_tricks/commit/490d557aadb459b931eb334298834b051cb592de.patch?full_index=1";
+      hash = "sha256-tAIHz+bNSD9FFLr3JbNqk1aI2wrPC21+Q7yG+XvTmaI=";
+    })
+  ];
+
   nativeCheckInputs = [
     numpy
     pandas
