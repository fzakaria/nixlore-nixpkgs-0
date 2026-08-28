From: "Dmitry Kalinkin" <dmitry.kalinkin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] python3Packages.snakemake-interface-common: add missing packaging dependency
Date: Fri, 28 Aug 2026 19:47:44 +0000
Message-ID: <557487.patch.18716b11031c@nixpkgs.nixlore.dev>
In-Reply-To: <557487@nixpkgs.nixlore.dev>
References: <557487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557487/commits/18716b11031ccee7b0ecad72f3d1315f341885d4
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Compared against upstream's pyproject.toml at the matching v1.23.0 tag:
dependencies = ["argparse-dataclass>=2.0.0", "ConfigArgParse>=1.7", "packaging >=24.0,<26.0"]

The in-tree patch (relax-packaging-dependency.patch, from upstream PR
#89) only relaxes the version upper bound on packaging, it does not
remove it as a dependency. `packaging` is genuinely imported by
`snakemake_interface_common/__init__.py`, so add it to `dependencies`.

Also reviewed the remaining snakemake-interface-* packages against
their respective upstream pyproject.toml files at the matching tags;
their dependency lists already match upstream exactly:
- snakemake-interface-executor-plugins (v9.4.0): snakemake-interface-common, throttler, argparse-dataclass
- snakemake-interface-logger-plugins (v2.1.0): snakemake-interface-common
- snakemake-interface-report-plugins (v1.3.0): snakemake-interface-common
- snakemake-interface-scheduler-plugins (v2.0.2): snakemake-interface-common
- snakemake-interface-storage-plugins: fixed in a previous commit

Verified by building each snakemake-interface-* package plus their
consumer python3Packages.snakemake.

Assisted-by: Claude Sonnet 5 <noreply@anthropic.com>
---
 .../python-modules/snakemake-interface-common/default.nix       | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/snakemake-interface-common/default.nix b/pkgs/development/python-modules/snakemake-interface-common/default.nix
index 11eafb41897a..6d75761241a1 100644
--- a/pkgs/development/python-modules/snakemake-interface-common/default.nix
+++ b/pkgs/development/python-modules/snakemake-interface-common/default.nix
@@ -10,6 +10,7 @@
   # dependencies
   argparse-dataclass,
   configargparse,
+  packaging,
 
   # tests
   pytestCheckHook,
@@ -48,6 +49,7 @@ buildPythonPackage (finalAttrs: {
   dependencies = [
     argparse-dataclass
     configargparse
+    packaging
   ];
 
   pythonImportsCheck = [ "snakemake_interface_common" ];
