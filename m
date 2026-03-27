From: "Luflosi" <luflosi@luflosi.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] phoc: add test to check that the version of a dependency is correct
Date: Fri, 27 Mar 2026 14:42:50 +0000
Message-ID: <504120.patch.fd3e58af5b23@nixpkgs.nixlore.dev>
In-Reply-To: <504120@nixpkgs.nixlore.dev>
References: <504120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504120/commits/fd3e58af5b23c6298b2320ad40b6c4a0e267eeab
X-GitHub-Login: Luflosi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Phoc declares a specific Git revision for GVDB in the file `subprojects/gvdb.wrap`. I think it is a good idea to give Phoc this exact version. When updating Phoc, it may happen that whoever is updating the package forgets to also update GVDB. To prevent this, add a simple test.
---
 pkgs/by-name/ph/phoc/package.nix               |  2 ++
 .../ph/phoc/test-dependency-versions.nix       | 18 ++++++++++++++++++
 2 files changed, 20 insertions(+)
 create mode 100644 pkgs/by-name/ph/phoc/test-dependency-versions.nix

diff --git a/pkgs/by-name/ph/phoc/package.nix b/pkgs/by-name/ph/phoc/package.nix
index 3e1e736268b7..d6a2b9c5e994 100644
--- a/pkgs/by-name/ph/phoc/package.nix
+++ b/pkgs/by-name/ph/phoc/package.nix
@@ -3,6 +3,7 @@
   stdenv,
   stdenvNoCC,
   fetchFromGitLab,
+  callPackage,
   meson,
   ninja,
   pkg-config,
@@ -101,6 +102,7 @@ stdenv.mkDerivation (finalAttrs: {
     tests.version = testers.testVersion {
       package = finalAttrs.finalPackage;
     };
+    tests.dependency-versions = callPackage ./test-dependency-versions.nix { inherit gvdb; };
     updateScript = nix-update-script { };
   };
 
diff --git a/pkgs/by-name/ph/phoc/test-dependency-versions.nix b/pkgs/by-name/ph/phoc/test-dependency-versions.nix
new file mode 100644
index 000000000000..2b08e3745f99
--- /dev/null
+++ b/pkgs/by-name/ph/phoc/test-dependency-versions.nix
@@ -0,0 +1,18 @@
+{
+  lib,
+  runCommand,
+  yq-go,
+  phoc,
+  gvdb,
+}:
+
+runCommand "phoc-test-dependency-versions" { } ''
+  phoc_wants_gvdb_revision="$('${lib.getExe yq-go}' --input-format ini --output-format ini '.wrap-git.revision' '${phoc.src}/subprojects/gvdb.wrap')"
+  phoc_gets_gvdb_revision='${gvdb.rev}'
+
+  if [ "$phoc_wants_gvdb_revision" != "$phoc_gets_gvdb_revision" ]; then
+    echo "Wrong GVDB version! Phoc wants GVDB Git revision $phoc_wants_gvdb_revision but we're providing $phoc_gets_gvdb_revision."
+    exit 1
+  fi
+  touch "$out"
+''
