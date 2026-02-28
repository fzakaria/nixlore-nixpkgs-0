From: "Adam Thompson-Sharpe" <adamthompsonsharpe@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.sphinxfeed-lsaffre: init at 0.3.5
Date: Sat, 28 Feb 2026 19:04:42 +0000
Message-ID: <495279.patch.3f105cf67935@nixpkgs.nixlore.dev>
In-Reply-To: <495279@nixpkgs.nixlore.dev>
References: <495279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495279/commits/3f105cf67935f5b616f18bc047eea194af9daf34
X-GitHub-Login: MysteryBlokHed
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../sphinxfeed-lsaffre/default.nix            | 35 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 37 insertions(+)
 create mode 100644 pkgs/development/python-modules/sphinxfeed-lsaffre/default.nix

diff --git a/pkgs/development/python-modules/sphinxfeed-lsaffre/default.nix b/pkgs/development/python-modules/sphinxfeed-lsaffre/default.nix
new file mode 100644
index 000000000000..0d7ccf308918
--- /dev/null
+++ b/pkgs/development/python-modules/sphinxfeed-lsaffre/default.nix
@@ -0,0 +1,35 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  hatchling,
+  feedgen,
+  python-dateutil,
+  sphinx,
+}:
+buildPythonPackage (finalAttrs: {
+  pname = "sphinxfeed-lsaffre";
+  version = "0.3.5";
+  pyproject = true;
+
+  src = fetchPypi {
+    pname = "sphinxfeed_lsaffre";
+    inherit (finalAttrs) version;
+    hash = "sha256-uwyAugA4JEkrheJ40CmZThqf/DZbSTBImZHIJeO3SLA=";
+  };
+
+  build-system = [ hatchling ];
+
+  dependencies = [
+    feedgen
+    python-dateutil
+    sphinx
+  ];
+
+  meta = {
+    description = "Sphinx extension for generating RSS feeds";
+    homepage = "https://github.com/lsaffre/sphinxfeed";
+    license = lib.licenses.bsd2;
+    maintainers = with lib.maintainers; [ MysteryBlokHed ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index cd681c56e654..c5513b8f8b24 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -18241,6 +18241,8 @@ self: super: with self; {
 
   sphinxext-rediraffe = callPackage ../development/python-modules/sphinxext-rediraffe { };
 
+  sphinxfeed-lsaffre = callPackage ../development/python-modules/sphinxfeed-lsaffre { };
+
   spiderpy = callPackage ../development/python-modules/spiderpy { };
 
   spidev = callPackage ../development/python-modules/spidev { };
