From: "Shelvacu" <git@shelvacu.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] partftpy: init at 0.4.0
Date: Sat, 01 Nov 2025 00:51:09 +0000
Message-ID: <457402.patch.cf67993b3e17@nixpkgs.nixlore.dev>
In-Reply-To: <457402@nixpkgs.nixlore.dev>
References: <457402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457402/commits/cf67993b3e17929aebd584c206bf82b7966fefe4
X-GitHub-Login: shelvacu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a fork of tftpy required for copyparty
---
 .../python-modules/partftpy/default.nix       | 38 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 40 insertions(+)
 create mode 100644 pkgs/development/python-modules/partftpy/default.nix

diff --git a/pkgs/development/python-modules/partftpy/default.nix b/pkgs/development/python-modules/partftpy/default.nix
new file mode 100644
index 000000000000..8a0df4e5f57a
--- /dev/null
+++ b/pkgs/development/python-modules/partftpy/default.nix
@@ -0,0 +1,38 @@
+# mostly copied from https://github.com/9001/copyparty/blob/hovudstraum/contrib/package/nix/partftpy/default.nix
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+}:
+buildPythonPackage rec {
+  pname = "partftpy";
+  version = "0.4.0";
+
+  src = fetchFromGitHub {
+    owner = "9001";
+    repo = "partftpy";
+    tag = "v${version}";
+    hash = "sha256-9+zY9OpGQ3LbORwtjEYZF1lRaQCLmSyQ9KQdxaOzMuM=";
+  };
+
+  postPatch = ''
+    # poor setuptools gets confused by this dir
+    rm -r t
+  '';
+
+  pyproject = true;
+
+  build-system = [ setuptools ];
+
+  pythonImportsCheck = [ "partftpy.TftpServer" ];
+
+  meta = {
+    description = "Pure Python TFTP library (copyparty fork of tftpy)";
+    homepage = "https://github.com/9001/partftpy";
+    changelog = "https://github.com/9001/partftpy/releases/tag/${version}";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.shelvacu ];
+    platforms = lib.platforms.all;
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 96b412d8e7a5..7533984b6ae0 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -11550,6 +11550,8 @@ self: super: with self; {
 
   partd = callPackage ../development/python-modules/partd { };
 
+  partftpy = callPackage ../development/python-modules/partftpy { };
+
   partial-json-parser = callPackage ../development/python-modules/partial-json-parser { };
 
   particle = callPackage ../development/python-modules/particle { };
