From: "Dmitry Kalinkin" <dmitry.kalinkin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] python3Packages.snakemake-storage-plugin-xrootd: fix checkPhase
Date: Fri, 28 Aug 2026 19:47:46 +0000
Message-ID: <557487.patch.738932478804@nixpkgs.nixlore.dev>
In-Reply-To: <557487@nixpkgs.nixlore.dev>
References: <557487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557487/commits/738932478804e48eef5b82d4d4934c0e182ee960
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: GLM 5.3 Flash <noreply@z.ai>
---
 .../snakemake-storage-plugin-xrootd/default.nix    | 14 +++++++++++---
 1 file changed, 11 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/snakemake-storage-plugin-xrootd/default.nix b/pkgs/development/python-modules/snakemake-storage-plugin-xrootd/default.nix
index 75e11a4fdc05..37fa04bf8952 100644
--- a/pkgs/development/python-modules/snakemake-storage-plugin-xrootd/default.nix
+++ b/pkgs/development/python-modules/snakemake-storage-plugin-xrootd/default.nix
@@ -20,9 +20,17 @@
   snakemake,
 }:
 
+# xrootd only exports "/tmp" by default, but pytest's tmp_path is under
+# $TMPDIR, so stat and directory-listing requests on test files would be
+# rejected with "[3010] ... is disallowed" unless we export more.
+let
+  serverConfig = pkgs.writers.writeText "xrootd-test-server.cfg" ''
+    all.export /
+  '';
+in
 buildPythonPackage (finalAttrs: {
   pname = "snakemake-storage-plugin-xrootd";
-  version = "1.1.0";
+  version = "1.2.0";
   pyproject = true;
   __structuredAttrs = true;
 
@@ -30,14 +38,14 @@ buildPythonPackage (finalAttrs: {
     owner = "snakemake";
     repo = "snakemake-storage-plugin-xrootd";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-vL9JD9h0ywsKpUPoXhgg6b+vwi7kxK8CF3L6HnAEidE=";
+    hash = "sha256-r4FCGSMJD/PijfExaV1Ps4NaxWMsvlqyBYCt73ENiJQ=";
   };
 
   postPatch = ''
     substituteInPlace tests/tests.py \
       --replace-fail \
         'subprocess.Popen(["xrootd",' \
-        'subprocess.Popen(["${lib.getExe pkgs.xrootd}",'
+        'subprocess.Popen(["${lib.getExe pkgs.xrootd}", "-c", "${serverConfig}",'
   '';
 
   build-system = [
