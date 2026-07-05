From: "david" <david@yoctobyte.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] esphome-device-builder: init at 1.0.29
Date: Sun, 05 Jul 2026 15:34:41 +0000
Message-ID: <538707.patch.bd250d9c8dcd@nixpkgs.nixlore.dev>
In-Reply-To: <538707@nixpkgs.nixlore.dev>
References: <538707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538707/commits/bd250d9c8dcdd0c63804a27c5917f47312e2a652
X-GitHub-Login: DavidvtWout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../es/esphome-device-builder/package.nix     | 66 +++++++++++++++++++
 .../default.nix                               |  2 +
 2 files changed, 68 insertions(+)
 create mode 100644 pkgs/by-name/es/esphome-device-builder/package.nix

diff --git a/pkgs/by-name/es/esphome-device-builder/package.nix b/pkgs/by-name/es/esphome-device-builder/package.nix
new file mode 100644
index 000000000000..6196c7ddc37d
--- /dev/null
+++ b/pkgs/by-name/es/esphome-device-builder/package.nix
@@ -0,0 +1,66 @@
+{
+  lib,
+  esphome,
+  fetchFromGitHub,
+  python3Packages,
+}:
+
+python3Packages.buildPythonApplication (
+  finalAttrs:
+  let
+    dependencies = with python3Packages; [
+      (python3Packages.toPythonModule esphome)
+      esphome-device-builder-frontend
+      aiohttp
+      aiohttp-asyncmdnsresolver
+      colorlog
+      cryptography
+      fnv-hash-fast
+      ifaddr
+      mashumaro
+      orjson
+      pyyaml
+      ruamel-yaml
+      voluptuous
+      zeroconf
+    ];
+  in
+  {
+    pname = "esphome-device-builder";
+    version = "1.0.29";
+    pyproject = true;
+
+    src = fetchFromGitHub {
+      owner = "esphome";
+      repo = "device-builder";
+      tag = finalAttrs.version;
+      hash = "sha256-23Uj2n9SlQ4FTqRky8IRg3OE04MxVcWB1z6DLfbFQ8E=";
+    };
+
+    build-system = with python3Packages; [ setuptools ];
+
+    pythonRelaxDeps = [ "zeroconf" ];
+
+    postPatch = ''
+      substituteInPlace pyproject.toml \
+        --replace-fail "version = \"0.0.0\"" "version = \"${finalAttrs.version}\""
+    '';
+
+    inherit dependencies;
+
+    passthru = {
+      pythonPath = python3Packages.makePythonPath dependencies;
+    };
+
+    __structuredAttrs = true;
+
+    meta = {
+      changelog = "https://github.com/esphome/esphome-device-builder/releases/tag/${finalAttrs.src.tag}";
+      description = "ESPHome Device Builder Dashboard";
+      homepage = "https://esphome.io/";
+      license = lib.licenses.asl20;
+      maintainers = with lib.maintainers; [ DavidvtWout ];
+      mainProgram = "esphome-device-builder";
+    };
+  }
+)
diff --git a/pkgs/development/python-modules/esphome-device-builder-frontend/default.nix b/pkgs/development/python-modules/esphome-device-builder-frontend/default.nix
index c5b1357ee82c..9e657c965414 100644
--- a/pkgs/development/python-modules/esphome-device-builder-frontend/default.nix
+++ b/pkgs/development/python-modules/esphome-device-builder-frontend/default.nix
@@ -41,6 +41,8 @@ buildPythonPackage (finalAttrs: {
     npm run build
   '';
 
+  __structuredAttrs = true;
+
   meta = {
     changelog = "https://github.com/esphome/esphome-device-builder-frontend/releases/tag/${finalAttrs.src.tag}";
     description = "Frontend for the ESPHome Device Builder";
