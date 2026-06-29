From: "BigflipBOT" <flipypr@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] amaranth-stubs: init at 0.5.0.0
Date: Mon, 29 Jun 2026 02:28:24 +0000
Message-ID: <536510.patch.e5a9e8351863@nixpkgs.nixlore.dev>
In-Reply-To: <536510@nixpkgs.nixlore.dev>
References: <536510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536510/commits/e5a9e83518635c5ffd736b44263b02a3e56ec088
X-GitHub-Login: BigflipBOT
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/amaranth-stubs/default.nix | 43 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 45 insertions(+)
 create mode 100644 pkgs/development/python-modules/amaranth-stubs/default.nix

diff --git a/pkgs/development/python-modules/amaranth-stubs/default.nix b/pkgs/development/python-modules/amaranth-stubs/default.nix
new file mode 100644
index 000000000000..f6f3d3e81197
--- /dev/null
+++ b/pkgs/development/python-modules/amaranth-stubs/default.nix
@@ -0,0 +1,43 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  fetchPypi,
+
+  amaranth,
+
+  setuptools,
+  setuptools-scm,
+}:
+buildPythonPackage (finalAttrs: {
+  pname = "amaranth_stubs";
+  version = "0.5.0.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "kuznia-rdzeni";
+    repo = "amaranth-stubs";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-tpZH1Wrl+03AheS3OA8m3NpWQygfqn1GMIfmwkpdyos=";
+  };
+
+  build-system = [
+    setuptools
+    setuptools-scm
+  ];
+
+  dependencies = [
+    amaranth
+  ];
+
+  # doCheck = false;
+
+  meta = {
+    description = "Typing stubs for Amaranth HDL, intended for use with Pyright";
+    homepage = "https://github.com/kuznia-rdzeni/amaranth-stubs/";
+    downloadPage = "https://pypi.org/project/amaranth-stubs/#amaranth_stubs-0.5.0.0.tar.gz";
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [ bigflipbot ];
+    platforms = lib.platforms.linux;
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 03d1906efcd4..58f443be552b 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -790,6 +790,8 @@ self: super: with self; {
 
   amaranth-soc = callPackage ../development/python-modules/amaranth-soc { };
 
+  amaranth-stubs = callPackage ../development/python-modules/amaranth-stubs { };
+
   amarna = callPackage ../development/python-modules/amarna { };
 
   amazon-ion = callPackage ../development/python-modules/amazon-ion { inherit (pkgs) cmake; };
