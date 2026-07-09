From: "Jamie Magee" <jamie.magee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.chefiq-ble: init at 1.0.1
Date: Thu, 09 Jul 2026 14:19:12 +0000
Message-ID: <540005.patch.1279f2a2d8a7@nixpkgs.nixlore.dev>
In-Reply-To: <540005@nixpkgs.nixlore.dev>
References: <540005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540005/commits/1279f2a2d8a7230bab63654d3c077a8146721217
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/chefiq-ble/default.nix     | 49 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 51 insertions(+)
 create mode 100644 pkgs/development/python-modules/chefiq-ble/default.nix

diff --git a/pkgs/development/python-modules/chefiq-ble/default.nix b/pkgs/development/python-modules/chefiq-ble/default.nix
new file mode 100644
index 000000000000..cd4b44ff58a6
--- /dev/null
+++ b/pkgs/development/python-modules/chefiq-ble/default.nix
@@ -0,0 +1,49 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  hatchling,
+  bluetooth-data-tools,
+  bluetooth-sensor-state-data,
+  home-assistant-bluetooth,
+  sensor-state-data,
+  pytest-cov-stub,
+  pytestCheckHook,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "chefiq-ble";
+  version = "1.0.1";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "Invader444";
+    repo = "chefiq-ble";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-aC0v3KtZEnEz90kJPxx0euUM/h6NzLnvI9WggImYQ5c=";
+  };
+
+  build-system = [ hatchling ];
+
+  dependencies = [
+    bluetooth-data-tools
+    bluetooth-sensor-state-data
+    home-assistant-bluetooth
+    sensor-state-data
+  ];
+
+  nativeCheckInputs = [
+    pytest-cov-stub
+    pytestCheckHook
+  ];
+
+  pythonImportsCheck = [ "chefiq_ble" ];
+
+  meta = {
+    description = "Passive BLE advertisement parser for Chef iQ wireless probes (CQ50/CQ60)";
+    homepage = "https://github.com/Invader444/chefiq-ble";
+    changelog = "https://github.com/Invader444/chefiq-ble/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.jamiemagee ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 1db7ee376332..e3604c024a57 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -3058,6 +3058,8 @@ self: super: with self; {
 
   cheetah3 = callPackage ../development/python-modules/cheetah3 { };
 
+  chefiq-ble = callPackage ../development/python-modules/chefiq-ble { };
+
   cheroot = callPackage ../development/python-modules/cheroot { };
 
   cherrypy = callPackage ../development/python-modules/cherrypy { };
