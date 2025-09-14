From: "Nico Felbinger" <nico@felbinger.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ifstate: add docs
Date: Sun, 14 Sep 2025 17:40:25 +0000
Message-ID: <442958.patch.0b7f8d45c684@nixpkgs.nixlore.dev>
In-Reply-To: <442958@nixpkgs.nixlore.dev>
References: <442958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442958/commits/0b7f8d45c6845df1f9954620a282c2e4b149284d
X-GitHub-Login: felbinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <7258858+supersandro2000@users.noreply.github.com>
---
 pkgs/by-name/if/ifstate/package.nix | 53 ++++++++++++++++++++++++-----
 1 file changed, 44 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/if/ifstate/package.nix b/pkgs/by-name/if/ifstate/package.nix
index 535082c4d0dc..e27f08bd0a80 100644
--- a/pkgs/by-name/if/ifstate/package.nix
+++ b/pkgs/by-name/if/ifstate/package.nix
@@ -1,5 +1,7 @@
 {
   lib,
+  stdenv,
+  yq,
   python3Packages,
   fetchFromGitea,
   iproute2,
@@ -12,18 +14,50 @@
 }:
 
 let
+  version = "2.0.1";
+  src = fetchFromGitea {
+    domain = "codeberg.org";
+    owner = "liske";
+    repo = "ifstate";
+    tag = version;
+    hash = "sha256-QxjziDlkbTxAVd3qA8u4+JT8NWJxBMVAp7G5Zma9d10=";
+  };
+  docs = stdenv.mkDerivation {
+    pname = "ifstate-docs";
+
+    inherit version src;
+
+    nativeBuildInputs = [ yq ];
+
+    buildInputs =
+      with python3Packages;
+      (
+        [
+          mkdocs-material
+          mkdocs-glightbox
+          mkdocs-minify-plugin
+        ]
+        ++ mkdocs-material.optional-dependencies.imaging
+      );
+
+    postPatch = ''
+      # git-revision-date requires a git repository
+      # privacy and social plugin require internet
+      yq -yi 'del(.plugins[] | select((type == "object" and (has("git-revision-date-localized") or has("social"))) or (type == "string" and . == "privacy")))' mkdocs.yaml
+    '';
+
+    buildPhase = ''
+      runHook preBuild
+      mkdir -p $out
+      mkdocs build -d $out
+      runHook postBuild
+    '';
+  };
   self = python3Packages.buildPythonApplication rec {
     pname = "ifstate";
-    version = "2.0.1";
-    pyproject = true;
+    inherit version src;
 
-    src = fetchFromGitea {
-      domain = "codeberg.org";
-      owner = "liske";
-      repo = "ifstate";
-      tag = version;
-      hash = "sha256-QxjziDlkbTxAVd3qA8u4+JT8NWJxBMVAp7G5Zma9d10=";
-    };
+    pyproject = true;
 
     postPatch = ''
       substituteInPlace libifstate/routing/__init__.py \
@@ -71,6 +105,7 @@ let
       };
       # needed for access in schema validaten in module
       jsonschema = "${self}/${python3Packages.python.sitePackages}/libifstate/schema/2/ifstate.conf.schema.json";
+      inherit docs;
     };
 
     meta = {
