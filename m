From: "Artur Sannikov" <git-sign@asannikov.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] metaphlan: init at 4.2.4
Date: Thu, 19 Nov 2026 17:29:01 +0000
Message-ID: <590527.patch.1f2f77a4a0bf@nixpkgs.nixlore.dev>
In-Reply-To: <590527@nixpkgs.nixlore.dev>
References: <590527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590527/commits/1f2f77a4a0bf58791b5bf73f21d7c8affbc7915e
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 491f91291474990c132e10e52bb23e3015601408)
---
 pkgs/by-name/me/metaphlan/package.nix | 48 +++++++++++++++++++++++++++
 1 file changed, 48 insertions(+)
 create mode 100644 pkgs/by-name/me/metaphlan/package.nix

diff --git a/pkgs/by-name/me/metaphlan/package.nix b/pkgs/by-name/me/metaphlan/package.nix
new file mode 100644
index 000000000000..26e27de3668a
--- /dev/null
+++ b/pkgs/by-name/me/metaphlan/package.nix
@@ -0,0 +1,48 @@
+{
+  python3Packages,
+  fetchFromGitHub,
+  lib,
+  bowtie2,
+  phylophlan,
+}:
+
+python3Packages.buildPythonApplication (finalAttrs: {
+  pname = "metaphlan";
+  version = "4.2.4";
+  pyproject = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "biobakery";
+    repo = "MetaPhlAn";
+    tag = finalAttrs.version;
+    hash = "sha256-qvjC6jozhv1dz/9eC9kEU/3OHMystX0020EyzrP71eQ=";
+  };
+
+  build-system = with python3Packages; [ setuptools ];
+
+  dependencies = with python3Packages; [
+    biom-format
+    biopython
+    dendropy
+    h5py
+    numpy
+    packaging
+    pandas
+    phylophlan
+    pysam
+    requests
+    scipy
+  ];
+
+  propagatedBuildInputs = [ bowtie2 ];
+
+  meta = {
+    description = "Computational tool for profiling the composition of microbial communities from metagenomic shotgun sequencing data";
+    homepage = "https://github.com/biobakery/MetaPhlAn";
+    license = lib.licenses.mit;
+    changelog = "https://github.com/biobakery/MetaPhlAn/releases/tag/${finalAttrs.src.tag}";
+    mainProgram = "metaphlan";
+    maintainers = with lib.maintainers; [ artur-sannikov ];
+  };
+})
