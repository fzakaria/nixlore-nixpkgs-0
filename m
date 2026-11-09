From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/8] python3Packages.swh-mosaic: init at 0.7.0
Date: Mon, 09 Nov 2026 21:27:12 +0000
Message-ID: <585705.patch.ef15bbb8e1c7@nixpkgs.nixlore.dev>
In-Reply-To: <585705@nixpkgs.nixlore.dev>
References: <585705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585705/commits/ef15bbb8e1c737c39a1cc0556044870f35815c27
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/swh-mosaic/default.nix     | 77 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 79 insertions(+)
 create mode 100644 pkgs/development/python-modules/swh-mosaic/default.nix

diff --git a/pkgs/development/python-modules/swh-mosaic/default.nix b/pkgs/development/python-modules/swh-mosaic/default.nix
new file mode 100644
index 000000000000..3955a54d2e27
--- /dev/null
+++ b/pkgs/development/python-modules/swh-mosaic/default.nix
@@ -0,0 +1,77 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitLab,
+  cargo,
+  hatch-requirements-txt,
+  hatch-rs,
+  hatch-vcs,
+  hatchling,
+  pkg-config,
+  rustPlatform,
+  rustc,
+  rust-jemalloc-sys,
+  zstd,
+  nix-update-script,
+  pkgs,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "swh-mosaic";
+  version = "0.7.0";
+  pyproject = true;
+
+  src = fetchFromGitLab {
+    domain = "gitlab.softwareheritage.org";
+    group = "swh";
+    owner = "devel";
+    repo = "swh-mosaic";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-1zHImrEnSIChC0eL+e89xbAnOTbaKLf18aTaXWfu9BI=";
+  };
+
+  cargoDeps = rustPlatform.fetchCargoVendor {
+    inherit (finalAttrs) pname version src;
+    hash = "sha256-7klHrx6N2h9egiLdSVki6i5GBPn7wMXrw3YbndreHbQ=";
+  };
+
+  build-system = [
+    cargo
+    hatch-requirements-txt
+    hatch-rs
+    hatch-vcs
+    hatchling
+    pkg-config
+    rustc
+  ];
+
+  nativeBuildInputs = [
+    rustPlatform.cargoSetupHook
+  ];
+
+  buildInputs = [
+    rust-jemalloc-sys
+    zstd
+  ];
+
+  pythonImportsCheck = [
+    "swh.mosaic"
+  ];
+
+  env = {
+    ZSTD_SYS_USE_PKG_CONFIG = true;
+    PKG_CONFIG_PATH = lib.makeSearchPathOutput "dev" "lib/pkgconfig" [
+      pkgs.zstd
+    ];
+  };
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "MOdular Storage of Archived and Indexed Contents from Software Heritage";
+    homepage = "https://gitlab.softwareheritage.org/swh/devel/swh-mosaic";
+    changelog = "https://gitlab.softwareheritage.org/swh/devel/swh-mosaic/-/blob/${finalAttrs.src.rev}/CHANGELOG.md";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ drupol ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 687a8bfd8cc9..456a4231157c 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -20510,6 +20510,8 @@ self: super: with self; {
 
   swh-model = callPackage ../development/python-modules/swh-model { };
 
+  swh-mosaic = callPackage ../development/python-modules/swh-mosaic { };
+
   swh-objstorage = callPackage ../development/python-modules/swh-objstorage { };
 
   swh-scanner = callPackage ../development/python-modules/swh-scanner { };
