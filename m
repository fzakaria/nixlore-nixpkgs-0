From: "Jamie Magee" <jamie.magee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.nexblue-api: init at 0.1.3
Date: Sat, 05 Sep 2026 05:16:36 +0000
Message-ID: <560111.patch.4b92396f36c4@nixpkgs.nixlore.dev>
In-Reply-To: <560111@nixpkgs.nixlore.dev>
References: <560111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560111/commits/4b92396f36c40fc6d12a043823d06997a6d4aa74
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/nexblue-api/default.nix    | 40 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 42 insertions(+)
 create mode 100644 pkgs/development/python-modules/nexblue-api/default.nix

diff --git a/pkgs/development/python-modules/nexblue-api/default.nix b/pkgs/development/python-modules/nexblue-api/default.nix
new file mode 100644
index 000000000000..24a81942ad98
--- /dev/null
+++ b/pkgs/development/python-modules/nexblue-api/default.nix
@@ -0,0 +1,40 @@
+{
+  lib,
+  aiohttp,
+  buildPythonPackage,
+  fetchFromGitHub,
+  hatchling,
+  pytestCheckHook,
+  pythonOlder,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "nexblue-api";
+  version = "0.1.3";
+  pyproject = true;
+
+  disabled = pythonOlder "3.13";
+
+  src = fetchFromGitHub {
+    owner = "NexBlue-AB";
+    repo = "nexblue-api";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-y9GDSI98n79Kob/Wpxihdi6EK9/bd1wqbpHPYV0vVzA=";
+  };
+
+  build-system = [ hatchling ];
+
+  dependencies = [ aiohttp ];
+
+  nativeCheckInputs = [ pytestCheckHook ];
+
+  pythonImportsCheck = [ "nexblue_api" ];
+
+  meta = {
+    description = "Async client for the NexBlue OpenAPI";
+    homepage = "https://github.com/NexBlue-AB/nexblue-api";
+    changelog = "https://github.com/NexBlue-AB/nexblue-api/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.asl20;
+    maintainers = [ lib.maintainers.jamiemagee ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 085921e791cd..f127d47bc1d7 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -11946,6 +11946,8 @@ self: super: with self; {
 
   newversion = callPackage ../development/python-modules/newversion { };
 
+  nexblue-api = callPackage ../development/python-modules/nexblue-api { };
+
   nexia = callPackage ../development/python-modules/nexia { };
 
   nextcloudmonitor = callPackage ../development/python-modules/nextcloudmonitor { };
