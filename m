From: "david" <david@yoctobyte.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] python3Packages.esphome-device-builder-frontend: init at 0.1.207
Date: Sun, 05 Jul 2026 15:34:40 +0000
Message-ID: <538707.patch.d91fa319ee46@nixpkgs.nixlore.dev>
In-Reply-To: <538707@nixpkgs.nixlore.dev>
References: <538707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538707/commits/d91fa319ee4680a45054e419bbe7e8d7d1033253
X-GitHub-Login: DavidvtWout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../default.nix                               | 51 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  4 ++
 2 files changed, 55 insertions(+)
 create mode 100644 pkgs/development/python-modules/esphome-device-builder-frontend/default.nix

diff --git a/pkgs/development/python-modules/esphome-device-builder-frontend/default.nix b/pkgs/development/python-modules/esphome-device-builder-frontend/default.nix
new file mode 100644
index 000000000000..c5b1357ee82c
--- /dev/null
+++ b/pkgs/development/python-modules/esphome-device-builder-frontend/default.nix
@@ -0,0 +1,51 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  fetchNpmDeps,
+  setuptools,
+  nodejs,
+  npmHooks,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "esphome-device-builder-frontend";
+  version = "0.1.207";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "esphome";
+    repo = "device-builder-frontend";
+    tag = finalAttrs.version;
+    hash = "sha256-63f9i0LC1xyNuB0rbH3/3N5RkOtRWXxjb2NBJcy85ao=";
+  };
+
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace-fail 'version = "0.0.0"' 'version = "${finalAttrs.version}"'
+  '';
+
+  npmDeps = fetchNpmDeps {
+    src = finalAttrs.src;
+    hash = "sha256-eMG0zuShFWuteaz8Zb8S8bZo7UAmjnKyhQSbZWfqIXU=";
+  };
+
+  build-system = [ setuptools ];
+
+  nativeBuildInputs = [
+    npmHooks.npmConfigHook
+    nodejs
+  ];
+
+  preBuild = ''
+    npm run build
+  '';
+
+  meta = {
+    changelog = "https://github.com/esphome/esphome-device-builder-frontend/releases/tag/${finalAttrs.src.tag}";
+    description = "Frontend for the ESPHome Device Builder";
+    homepage = "https://github.com/esphome/esphome-device-builder-frontend";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ DavidvtWout ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index ef5dea667994..f54c72760cd9 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5519,6 +5519,10 @@ self: super: with self; {
 
   esphome-dashboard-api = callPackage ../development/python-modules/esphome-dashboard-api { };
 
+  esphome-device-builder-frontend =
+    callPackage ../development/python-modules/esphome-device-builder-frontend
+      { };
+
   esphome-glyphsets = callPackage ../development/python-modules/esphome-glyphsets { };
 
   esprima = callPackage ../development/python-modules/esprima { };
