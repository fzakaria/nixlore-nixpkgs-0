From: "mulatta" <67085791+mulatta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pyzotero: init at 1.10.0
Date: Wed, 11 Feb 2026 02:56:25 +0000
Message-ID: <489296.patch.15c494945ced@nixpkgs.nixlore.dev>
In-Reply-To: <489296@nixpkgs.nixlore.dev>
References: <489296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489296/commits/15c494945ced5d975bb28800111397c7b66d7c3b
X-GitHub-Login: mulatta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pyzotero/default.nix       | 65 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 67 insertions(+)
 create mode 100644 pkgs/development/python-modules/pyzotero/default.nix

diff --git a/pkgs/development/python-modules/pyzotero/default.nix b/pkgs/development/python-modules/pyzotero/default.nix
new file mode 100644
index 000000000000..ae505b8aa3ce
--- /dev/null
+++ b/pkgs/development/python-modules/pyzotero/default.nix
@@ -0,0 +1,65 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  uv-build,
+  bibtexparser,
+  click,
+  feedparser,
+  httpx,
+  mcp,
+  whenever,
+  pythonOlder,
+}:
+buildPythonPackage (finalAttrs: {
+  pname = "pyzotero";
+  version = "1.10.0";
+  pyproject = true;
+
+  disabled = pythonOlder "3.9";
+
+  src = fetchFromGitHub {
+    owner = "urschrei";
+    repo = "pyzotero";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-61FvzGUd0cThYu8LxhZO+ChTywTgkYtuXo4DBJpxT1A=";
+  };
+
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace-fail "uv_build>=0.8.14,<0.9.0" "uv_build"
+
+    # Remove entrypoints that depend on optional dependencies (click, mcp)
+    # to avoid ModuleNotFoundError at runtime
+    substituteInPlace pyproject.toml \
+      --replace-fail 'pyzotero = "pyzotero.cli:main"' "" \
+      --replace-fail 'pyzotero-mcp = "pyzotero.mcp_server:main"' ""
+  '';
+
+  build-system = [ uv-build ];
+
+  dependencies = [
+    bibtexparser
+    feedparser
+    httpx
+    whenever
+  ];
+
+  optional-dependencies = {
+    cli = [ click ];
+    mcp = [ mcp ];
+  };
+
+  # Tests require network access (Zotero API)
+  doCheck = false;
+
+  pythonImportsCheck = [ "pyzotero" ];
+
+  meta = {
+    description = "Pyzotero: a Python client for the Zotero API";
+    homepage = "https://github.com/urschrei/pyzotero";
+    changelog = "https://github.com/urschrei/pyzotero/blob/${finalAttrs.src.tag}/CHANGES.md";
+    license = lib.licenses.blueOak100;
+    maintainers = with lib.maintainers; [ mulatta ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 159bf67230b3..7b058a18dcde 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -16055,6 +16055,8 @@ self: super: with self; {
 
   pyzmq = callPackage ../development/python-modules/pyzmq { };
 
+  pyzotero = callPackage ../development/python-modules/pyzotero { };
+
   pyzstd = callPackage ../development/python-modules/pyzstd { zstd-c = pkgs.zstd; };
 
   pyzx = callPackage ../development/python-modules/pyzx { };
