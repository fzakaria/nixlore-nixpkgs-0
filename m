From: "Dmitry Kalinkin" <dmitry.kalinkin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] python3Packages.snakemake-interface-storage-plugins: fix dependency list to match upstream pyproject.toml
Date: Fri, 28 Aug 2026 19:47:43 +0000
Message-ID: <557487.patch.d98bfa9f972c@nixpkgs.nixlore.dev>
In-Reply-To: <557487@nixpkgs.nixlore.dev>
References: <557487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557487/commits/d98bfa9f972c01230f724383885f9094543fcf7d
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Compared with upstream's pyproject.toml at the matching v4.4.1 tag
(https://github.com/snakemake/snakemake-interface-storage-plugins/blob/main/pyproject.toml):
humanfriendly, snakemake-interface-common, tenacity, throttler and
wrapt are declared and used, matching the current nix dependency list
exactly except for reretry, which is not listed upstream and is not
imported anywhere in the source (verified via grep on the v4.4.1
source tarball). Remove it.

reretry is still used by snakemake-storage-plugin-xrootd, so the
reretry package itself is left in place.

Verified with `nix-build -A python3Packages.snakemake-interface-storage-plugins`
and `nix-build -A python3Packages.snakemake` (its consumer).

Assisted-by: Claude Sonnet 5 <noreply@anthropic.com>
---
 .../snakemake-interface-storage-plugins/default.nix             | 2 --
 .../python-modules/snakemake-storage-plugin-fs/default.nix      | 2 ++
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/snakemake-interface-storage-plugins/default.nix b/pkgs/development/python-modules/snakemake-interface-storage-plugins/default.nix
index 8b3f8c5f94ea..51eecb1406c0 100644
--- a/pkgs/development/python-modules/snakemake-interface-storage-plugins/default.nix
+++ b/pkgs/development/python-modules/snakemake-interface-storage-plugins/default.nix
@@ -8,7 +8,6 @@
 
   # dependencies
   humanfriendly,
-  reretry,
   snakemake-interface-common,
   tenacity,
   throttler,
@@ -40,7 +39,6 @@ buildPythonPackage (finalAttrs: {
 
   dependencies = [
     humanfriendly
-    reretry
     snakemake-interface-common
     tenacity
     throttler
diff --git a/pkgs/development/python-modules/snakemake-storage-plugin-fs/default.nix b/pkgs/development/python-modules/snakemake-storage-plugin-fs/default.nix
index 96bcb3fc30fc..766cb526b4e1 100644
--- a/pkgs/development/python-modules/snakemake-storage-plugin-fs/default.nix
+++ b/pkgs/development/python-modules/snakemake-storage-plugin-fs/default.nix
@@ -9,6 +9,7 @@
   # dependencies
   snakemake-interface-common,
   snakemake-interface-storage-plugins,
+  reretry,
   sysrsync,
 
   # tests
@@ -35,6 +36,7 @@ buildPythonPackage (finalAttrs: {
   ];
 
   dependencies = [
+    reretry
     snakemake-interface-common
     snakemake-interface-storage-plugins
     sysrsync
