From: "BigflipBOT" <flipypr@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] amaranth-stubs: init at 0.5.0.0
Date: Mon, 29 Jun 2026 19:16:55 +0000
Message-ID: <536766.patch.257ec6b737c2@nixpkgs.nixlore.dev>
In-Reply-To: <536766@nixpkgs.nixlore.dev>
References: <536766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536766/commits/257ec6b737c2a3288587b2371ab9f02d58831de9
X-GitHub-Login: BigflipBOT
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/amaranth-stubs/default.nix | 41 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 43 insertions(+)
 create mode 100644 pkgs/development/python-modules/amaranth-stubs/default.nix

diff --git a/pkgs/development/python-modules/amaranth-stubs/default.nix b/pkgs/development/python-modules/amaranth-stubs/default.nix
new file mode 100644
index 000000000000..b95b52b79148
--- /dev/null
+++ b/pkgs/development/python-modules/amaranth-stubs/default.nix
@@ -0,0 +1,41 @@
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
+  meta = {
+    description = "Typing stubs for Amaranth HDL, intended for use with Pyright";
+    homepage = "https://github.com/kuznia-rdzeni/amaranth-stubs/";
+    downloadPage = "https://github.com/kuznia-rdzeni/amaranth-stubs/releases";
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [ bigflipbot ];
+    platforms = lib.platforms.linux;
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 7e4d095655c1..340b2f1fdb2a 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -792,6 +792,8 @@ self: super: with self; {
 
   amaranth-soc = callPackage ../development/python-modules/amaranth-soc { };
 
+  amaranth-stubs = callPackage ../development/python-modules/amaranth-stubs { };
+
   amarna = callPackage ../development/python-modules/amarna { };
 
   amazon-ion = callPackage ../development/python-modules/amazon-ion { inherit (pkgs) cmake; };
