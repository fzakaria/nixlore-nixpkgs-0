From: "Stefan Haan" <stefan@kikeriki.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.rdata: init at 1.1.0
Date: Fri, 14 Aug 2026 11:19:13 +0000
Message-ID: <552621.patch.146d38701ca0@nixpkgs.nixlore.dev>
In-Reply-To: <552621@nixpkgs.nixlore.dev>
References: <552621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552621/commits/146d38701ca089759a78f1d1ecb3b1b7888c6d98
X-GitHub-Login: haansn08
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/rdata/default.nix          | 46 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 48 insertions(+)
 create mode 100644 pkgs/development/python-modules/rdata/default.nix

diff --git a/pkgs/development/python-modules/rdata/default.nix b/pkgs/development/python-modules/rdata/default.nix
new file mode 100644
index 000000000000..fdce9ec6bd8b
--- /dev/null
+++ b/pkgs/development/python-modules/rdata/default.nix
@@ -0,0 +1,46 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  numpy,
+  xarray,
+  pandas,
+  typing-extensions,
+  pytestCheckHook,
+}:
+buildPythonPackage (finalAttrs: {
+  pname = "rdata";
+  version = "1.1.0";
+  pyproject = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "vnmabus";
+    repo = "rdata";
+    tag = finalAttrs.version;
+    hash = "sha256-XahRMgXzLNB8AW7lJ5K1t9mp2pAs3tCY9mEJa1t1dpE=";
+  };
+
+  build-system = [
+    setuptools
+  ];
+
+  dependencies = [
+    numpy
+    xarray
+    pandas
+    typing-extensions
+  ];
+
+  nativeCheckInputs = [ pytestCheckHook ];
+
+  meta = {
+    description = "Python library for R datasets";
+    homepage = "https://github.com/vnmabus/rdata";
+    changelog = "https://github.com/vnmabus/rdata/blob/${finalAttrs.src.tag}/CHANGELOG.md";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ haansn08 ];
+    platforms = lib.platforms.all;
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 478243941647..b22af9ecf5b1 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -17539,6 +17539,8 @@ self: super: with self; {
 
   rctclient = callPackage ../development/python-modules/rctclient { };
 
+  rdata = callPackage ../development/python-modules/rdata { };
+
   rdbtools = callPackage ../development/python-modules/rdbtools { };
 
   rdflib = callPackage ../development/python-modules/rdflib { };
