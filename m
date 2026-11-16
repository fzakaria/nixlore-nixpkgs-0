From: "Jamie Magee" <jamie.magee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 011/100] python3Packages.bosch-shc-camera-client: init at 0.7.0
Date: Mon, 16 Nov 2026 14:53:10 +0000
Message-ID: <589054.patch.43ddf900bd16@nixpkgs.nixlore.dev>
In-Reply-To: <589054@nixpkgs.nixlore.dev>
References: <589054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589054/commits/43ddf900bd16cd2ee66004da54367c2df5849c3d
X-GitHub-Login: isomarcte
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../bosch-shc-camera-client/default.nix       | 45 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 47 insertions(+)
 create mode 100644 pkgs/development/python-modules/bosch-shc-camera-client/default.nix

diff --git a/pkgs/development/python-modules/bosch-shc-camera-client/default.nix b/pkgs/development/python-modules/bosch-shc-camera-client/default.nix
new file mode 100644
index 000000000000..59f1450d135e
--- /dev/null
+++ b/pkgs/development/python-modules/bosch-shc-camera-client/default.nix
@@ -0,0 +1,45 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  aiohttp,
+  defusedxml,
+  hatchling,
+  pytest-asyncio,
+  pytestCheckHook,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "bosch-shc-camera-client";
+  version = "0.7.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "mosandlt";
+    repo = "bosch-shc-camera-client";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-bvDnTmQSNK4uoCljQzeIiFMBCNi9crH1O1cKsKQuZsE=";
+  };
+
+  build-system = [ hatchling ];
+
+  dependencies = [
+    aiohttp
+    defusedxml
+  ];
+
+  nativeCheckInputs = [
+    pytest-asyncio
+    pytestCheckHook
+  ];
+
+  pythonImportsCheck = [ "bosch_shc_camera_client" ];
+
+  meta = {
+    description = "Client library for Bosch Smart Home Camera cloud and local APIs";
+    homepage = "https://github.com/mosandlt/bosch-shc-camera-client";
+    changelog = "https://github.com/mosandlt/bosch-shc-camera-client/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.jamiemagee ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 412dfadddcca..e35491577653 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2668,6 +2668,8 @@ self: super: with self; {
 
   bosch-alarm-mode2 = callPackage ../development/python-modules/bosch-alarm-mode2 { };
 
+  bosch-shc-camera-client = callPackage ../development/python-modules/bosch-shc-camera-client { };
+
   boschshcpy = callPackage ../development/python-modules/boschshcpy { };
 
   bot-safe-agents = callPackage ../development/python-modules/bot-safe-agents { };
