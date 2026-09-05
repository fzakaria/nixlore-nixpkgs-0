From: "Jamie Magee" <jamie.magee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.iseo-argo-ble: init at 0.9.6
Date: Sat, 05 Sep 2026 02:27:33 +0000
Message-ID: <560088.patch.4ed196cb4f85@nixpkgs.nixlore.dev>
In-Reply-To: <560088@nixpkgs.nixlore.dev>
References: <560088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560088/commits/4ed196cb4f85fa996d9c43b00be097db8d41b603
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/iseo-argo-ble/default.nix  | 45 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 47 insertions(+)
 create mode 100644 pkgs/development/python-modules/iseo-argo-ble/default.nix

diff --git a/pkgs/development/python-modules/iseo-argo-ble/default.nix b/pkgs/development/python-modules/iseo-argo-ble/default.nix
new file mode 100644
index 000000000000..e562057a920c
--- /dev/null
+++ b/pkgs/development/python-modules/iseo-argo-ble/default.nix
@@ -0,0 +1,45 @@
+{
+  lib,
+  bleak,
+  buildPythonPackage,
+  cryptography,
+  fetchFromGitHub,
+  hatchling,
+  pytest-asyncio,
+  pytestCheckHook,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "iseo-argo-ble";
+  version = "0.9.6";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "FezVrasta";
+    repo = "iseo-argo-ble";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-kIdAN8OhzSNW6jqN9ZNli0/RDZr7WNHNPulNYs9+o7U=";
+  };
+
+  build-system = [ hatchling ];
+
+  dependencies = [
+    bleak
+    cryptography
+  ];
+
+  nativeCheckInputs = [
+    pytest-asyncio
+    pytestCheckHook
+  ];
+
+  pythonImportsCheck = [ "iseo_argo_ble" ];
+
+  meta = {
+    description = "ISEO Argo BLE Lock protocol library";
+    homepage = "https://github.com/FezVrasta/iseo-argo-ble";
+    changelog = "https://github.com/FezVrasta/iseo-argo-ble/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.jamiemagee ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 085921e791cd..b8f42189bb5c 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -8538,6 +8538,8 @@ self: super: with self; {
 
   isbnlib = callPackage ../development/python-modules/isbnlib { };
 
+  iseo-argo-ble = callPackage ../development/python-modules/iseo-argo-ble { };
+
   islpy = callPackage ../development/python-modules/islpy { isl = pkgs.isl_0_27; };
 
   ismartgate = callPackage ../development/python-modules/ismartgate { };
