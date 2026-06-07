From: "Jamie Magee" <jamie.magee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.ha-xthings-cloud: init at 1.0.5
Date: Sun, 07 Jun 2026 06:02:40 +0000
Message-ID: <529034.patch.02df528ea386@nixpkgs.nixlore.dev>
In-Reply-To: <529034@nixpkgs.nixlore.dev>
References: <529034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529034/commits/02df528ea386f5a2f0cdd5519ab336b7102a1423
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ha-xthings-cloud/default.nix              | 38 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 40 insertions(+)
 create mode 100644 pkgs/development/python-modules/ha-xthings-cloud/default.nix

diff --git a/pkgs/development/python-modules/ha-xthings-cloud/default.nix b/pkgs/development/python-modules/ha-xthings-cloud/default.nix
new file mode 100644
index 000000000000..c7a5453ebc79
--- /dev/null
+++ b/pkgs/development/python-modules/ha-xthings-cloud/default.nix
@@ -0,0 +1,38 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  aiohttp,
+  pyjwt,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "ha-xthings-cloud";
+  version = "1.0.5";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "XthingsJacobs";
+    repo = "ha-xthings-cloud";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-Qz/JOvOcT7GicqduNOi4r9F2xqtQLX9d8D1zQb5oAUo=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    aiohttp
+    pyjwt
+  ];
+
+  pythonImportsCheck = [ "ha_xthings_cloud" ];
+
+  meta = {
+    description = "Async Python client for Xthings Cloud API";
+    homepage = "https://github.com/XthingsJacobs/ha-xthings-cloud";
+    changelog = "https://github.com/XthingsJacobs/ha-xthings-cloud/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.asl20;
+    maintainers = [ lib.maintainers.jamiemagee ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 89ca0b58fe5f..ad2c69f3b99d 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -6974,6 +6974,8 @@ self: super: with self; {
 
   ha-silabs-firmware-client = callPackage ../development/python-modules/ha-silabs-firmware-client { };
 
+  ha-xthings-cloud = callPackage ../development/python-modules/ha-xthings-cloud { };
+
   habanero = callPackage ../development/python-modules/habanero { };
 
   habiticalib = callPackage ../development/python-modules/habiticalib { };
