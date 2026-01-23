From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] inkscape-extensions.inkstitch: Avoid overriding inkex
Date: Fri, 23 Jan 2026 17:16:01 +0000
Message-ID: <483120.patch.568648a3dee5@nixpkgs.nixlore.dev>
In-Reply-To: <483120@nixpkgs.nixlore.dev>
References: <483120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483120/commits/568648a3dee53e43952f9a5f8ac69347fb9ceb39
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apply patch to be able to use stable version of inkex.
---
 .../inkscape/extensions/inkstitch/default.nix | 31 ++++++-------------
 1 file changed, 9 insertions(+), 22 deletions(-)

diff --git a/pkgs/applications/graphics/inkscape/extensions/inkstitch/default.nix b/pkgs/applications/graphics/inkscape/extensions/inkstitch/default.nix
index be267ad83b7c..7ad563339584 100644
--- a/pkgs/applications/graphics/inkscape/extensions/inkstitch/default.nix
+++ b/pkgs/applications/graphics/inkscape/extensions/inkstitch/default.nix
@@ -2,37 +2,17 @@
   lib,
   python3,
   fetchFromGitHub,
-  fetchFromGitLab,
+  fetchpatch,
   gettext,
 }:
 let
-  # on update check compatibility to nixpkgs inkex
   version = "3.2.2";
 
-  # remove and use nixpkgs version is recent enough
-  inkex' = python3.pkgs.inkex.overrideAttrs (old: rec {
-    # this is no special commit, just the most recent as of writing
-    version = "3150a5b3b06f7e4c2104d9e8eb6dc448982bb2b0";
-    src = fetchFromGitLab {
-      owner = "inkscape";
-      repo = "extensions";
-      rev = "${version}";
-      hash = "sha256-FYBZ66ERC3nVYCaAmFPqKnBxDOKAoQwT14C0fKLn10c=";
-    };
-
-    postPatch = ''
-      substituteInPlace pyproject.toml \
-        --replace-fail 'scour = "^0.37"' 'scour = ">=0.37"'
-    '';
-  });
-
   dependencies =
     with python3.pkgs;
     [
       pyembroidery
-      # inkex upstream release & nixpkgs is too old
-      # use nixpkgs inkex once up to date
-      inkex'
+      inkex
       wxpython
       networkx
       platformdirs
@@ -94,6 +74,13 @@ python3.pkgs.buildPythonApplication {
     ./0002-plugin-invocation-use-python-script-as-entrypoint.patch
     ./0003-lazy-load-module-to-access-global_settings.patch
     ./0004-enable-force-insertion-of-python-path.patch
+
+    # Fix compatibility with inkex 1.4
+    # https://github.com/inkstitch/inkstitch/pull/3825
+    (fetchpatch {
+      url = "https://github.com/inkstitch/inkstitch/commit/454b5ee1a00e9d4b96f5f057a8611da68a6cc796.patch";
+      hash = "sha256-nAs1rAr3lvN5Qwhj0I+7puM3R2X1NoHpB0ltvlwHDXA=";
+    })
   ];
 
   doCheck = false;
