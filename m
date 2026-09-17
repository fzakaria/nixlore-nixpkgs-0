From: =?utf-8?q?Ruben_B=C3=B8rseth?= <rubbr@sundhedsdata.dk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] python3Packages.ga4gh: init at 2.3.3
Date: Thu, 17 Sep 2026 13:49:14 +0000
Message-ID: <564215.patch.194b66c40093@nixpkgs.nixlore.dev>
In-Reply-To: <564215@nixpkgs.nixlore.dev>
References: <564215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564215/commits/194b66c40093d53f9f935c7368ff6cbcabf3d879
X-GitHub-Login: rub-br
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/ga4gh/default.nix          | 68 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 70 insertions(+)
 create mode 100644 pkgs/development/python-modules/ga4gh/default.nix

diff --git a/pkgs/development/python-modules/ga4gh/default.nix b/pkgs/development/python-modules/ga4gh/default.nix
new file mode 100644
index 000000000000..17b26b8b98e7
--- /dev/null
+++ b/pkgs/development/python-modules/ga4gh/default.nix
@@ -0,0 +1,68 @@
+{
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools-scm,
+  setuptools,
+  pydantic,
+  bioutils,
+  requests,
+  canonicaljson,
+  psycopg2-binary,
+  dill,
+  pysam,
+  enableExtra ? true,
+  click,
+  biocommons-seqrepo,
+  hgvs,
+  pyyaml,
+  lib,
+  libpq,
+}:
+buildPythonPackage (finalAttrs: {
+  pname = "ga4gh.vrs";
+  version = "2.3.3";
+
+  src = fetchFromGitHub {
+    owner = "ga4gh";
+    repo = "vrs-python";
+    tag = finalAttrs.version;
+    hash = "sha256-6ULUSnrJmIo6ne4cCNAgZDKcGSsffUhKXZ0/5RjbSAA=";
+  };
+
+  pyproject = true;
+
+  build-system = [
+    setuptools
+    setuptools-scm
+  ];
+
+  nativeBuildInputs = [
+    libpq
+  ];
+
+  dependencies = [
+    pydantic
+    bioutils
+    requests
+    canonicaljson
+  ]
+  ++ lib.optionals enableExtra [
+    psycopg2-binary
+    dill
+    pysam
+    click
+    biocommons-seqrepo
+    hgvs
+    pyyaml
+  ];
+
+  pythonCheckImports = [ "ga4gh.vrs" ];
+
+  meta = {
+    changelog = "https://github.com/ga4gh/vrs-python/releases/tag/${finalAttrs.src.tag}";
+    description = "GA4GH Variation Representation Python Implementation";
+    homepage = "https://github.com/ga4gh/vrs";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ rub-br ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 1be6eb2baf14..94b4a3f1a5b7 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -6614,6 +6614,8 @@ self: super: with self; {
 
   g2pkk = callPackage ../development/python-modules/g2pkk { };
 
+  ga4gh = callPackage ../development/python-modules/ga4gh { };
+
   galario = toPythonModule (
     pkgs.galario.override {
       enablePython = true;
