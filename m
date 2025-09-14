From: "Sylvain Fankhauser" <sephi@nibelheim.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] thumbor-plugins-gifv: init at 0.1.5
Date: Sun, 14 Sep 2025 08:02:52 +0000
Message-ID: <442841.patch.b28b29805be2@nixpkgs.nixlore.dev>
In-Reply-To: <442841@nixpkgs.nixlore.dev>
References: <442841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442841/commits/b28b29805be23af41e894fe1e94dbbe470dab420
X-GitHub-Login: sephii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../thumbor-plugins-gifv/default.nix          | 38 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 40 insertions(+)
 create mode 100644 pkgs/development/python-modules/thumbor-plugins-gifv/default.nix

diff --git a/pkgs/development/python-modules/thumbor-plugins-gifv/default.nix b/pkgs/development/python-modules/thumbor-plugins-gifv/default.nix
new file mode 100644
index 000000000000..b88fa99377ea
--- /dev/null
+++ b/pkgs/development/python-modules/thumbor-plugins-gifv/default.nix
@@ -0,0 +1,38 @@
+{
+  lib,
+  fetchFromGitHub,
+  python3Packages,
+  setuptools,
+  buildPythonPackage,
+  webcolors,
+}:
+buildPythonPackage rec {
+  pname = "thumbor-plugins-gifv";
+  version = "0.1.5";
+
+  src = fetchFromGitHub {
+    owner = "thumbor";
+    repo = "thumbor-plugins";
+    tag = "thumbor-plugins-gifv-v${version}";
+    hash = "sha256-P1EhAUTIyjAY5nXYoB7F67QqQHlxdz7JzRoPcRFN8f0=";
+  };
+
+  sourceRoot = "${src.name}/thumbor_plugins/optimizers/gifv";
+
+  pyproject = true;
+
+  build-system = [
+    setuptools
+  ];
+
+  dependencies = [ webcolors ];
+
+  pythonRelaxDeps = [ "webcolors" ];
+
+  meta = {
+    description = "Gifv plugin for Thumbor";
+    homepage = "https://github.com/thumbor/thumbor-plugins/tree/master/thumbor_plugins/optimizers/gifv";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.sephi ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index dd31836c8efd..4ba8cd67e583 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -18476,6 +18476,8 @@ self: super: with self; {
 
   thttp = callPackage ../development/python-modules/thttp { };
 
+  thumbor-plugins-gifv = callPackage ../development/python-modules/thumbor-plugins-gifv { };
+
   tianshou = callPackage ../development/python-modules/tianshou { };
 
   tidalapi = callPackage ../development/python-modules/tidalapi { };
