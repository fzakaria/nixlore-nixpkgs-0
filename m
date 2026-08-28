From: "Dmitry Kalinkin" <dmitry.kalinkin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] python3Packages.snakemake: fix dependency list to match upstream pyproject.toml
Date: Fri, 28 Aug 2026 19:47:41 +0000
Message-ID: <557487.patch.52f572529a74@nixpkgs.nixlore.dev>
In-Reply-To: <557487@nixpkgs.nixlore.dev>
References: <557487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557487/commits/52f572529a74e05c272fb1256b5f64076781602f
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Compared the runtime dependencies declared in package.nix against
snakemake's own pyproject.toml (checked at the matching v9.23.1 tag):

- Add missing dependencies that are actually imported: platformdirs
  (replaces the removed appdirs usage, code now imports
  `from platformdirs import AppDirs`), dpath, packaging and referencing.
- Remove unused dependencies that are not imported anywhere in the
  source: appdirs, datrie, reretry, stopit and toposort. Notably,
  stopit is currently marked broken on python3.14, which made the
  package fail to evaluate; removing this unused dependency fixes
  that.
- Relax the docutils version constraint via pythonRelaxDeps, since
  nixpkgs' docutils (0.23) is newer than upstream's pinned
  `<0.23,>=0.20` range, which otherwise fails pythonRuntimeDepsCheck.

Verified with `nix-build -A python3Packages.snakemake` and running
`snakemake --version`.

Assisted-by: Claude Sonnet 5 <noreply@anthropic.com>
---
 pkgs/by-name/sn/snakemake/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/sn/snakemake/package.nix b/pkgs/by-name/sn/snakemake/package.nix
index d3fd4a7a9acb..dbad1dead0c6 100644
--- a/pkgs/by-name/sn/snakemake/package.nix
+++ b/pkgs/by-name/sn/snakemake/package.nix
@@ -36,28 +36,30 @@ python3Packages.buildPythonApplication (finalAttrs: {
   build-system = with python3Packages; [ setuptools-scm ];
 
   pythonRelaxDeps = [
+    "docutils"
     "packaging"
     "sqlmodel"
   ];
   dependencies = with python3Packages; [
-    appdirs
     conda-inject
     configargparse
     connection-pool
-    datrie
     docutils
+    dpath
     gitpython
     humanfriendly
     immutables
     jinja2
     jsonschema
     nbformat
+    packaging
+    platformdirs
     psutil
     pulp
     pygments
     pyyaml
+    referencing
     requests
-    reretry
     smart-open
     snakemake-interface-common
     snakemake-interface-executor-plugins
@@ -66,11 +68,9 @@ python3Packages.buildPythonApplication (finalAttrs: {
     snakemake-interface-scheduler-plugins
     snakemake-interface-storage-plugins
     sqlmodel
-    stopit
     tabulate
     tenacity
     throttler
-    toposort
     wrapt
     yte
   ];
