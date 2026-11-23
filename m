From: "Jamie Magee" <jamie.magee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.pylondonair: init at 0.1.1
Date: Mon, 23 Nov 2026 05:08:40 +0000
Message-ID: <591966.patch.cc0bf557b983@nixpkgs.nixlore.dev>
In-Reply-To: <591966@nixpkgs.nixlore.dev>
References: <591966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591966/commits/cc0bf557b9831e80e867b2b0c512b9e9ee1d7eb6
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pylondonair/default.nix    | 41 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 43 insertions(+)
 create mode 100644 pkgs/development/python-modules/pylondonair/default.nix

diff --git a/pkgs/development/python-modules/pylondonair/default.nix b/pkgs/development/python-modules/pylondonair/default.nix
new file mode 100644
index 000000000000..667934ba11a9
--- /dev/null
+++ b/pkgs/development/python-modules/pylondonair/default.nix
@@ -0,0 +1,41 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  hatchling,
+  aiohttp,
+  pytest-asyncio,
+  pytestCheckHook,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "pylondonair";
+  version = "0.1.1";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "MichaelMKKelly";
+    repo = "pylondonair";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-VdNp7LbwiaJHdnr6v9hhinWj0k7RuaBhXvyPn+xcQWQ=";
+  };
+
+  build-system = [ hatchling ];
+
+  dependencies = [ aiohttp ];
+
+  nativeCheckInputs = [
+    pytest-asyncio
+    pytestCheckHook
+  ];
+
+  pythonImportsCheck = [ "pylondonair" ];
+
+  meta = {
+    description = "Async Python client for the London Air (Imperial College London) air-quality API";
+    homepage = "https://github.com/MichaelMKKelly/pylondonair";
+    changelog = "https://github.com/MichaelMKKelly/pylondonair/blob/${finalAttrs.src.tag}/CHANGELOG.md";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.jamiemagee ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index a6c7a7b0cc87..e68958238ec2 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -15692,6 +15692,8 @@ self: super: with self; {
 
   pyloggermanager = callPackage ../development/python-modules/pyloggermanager { };
 
+  pylondonair = callPackage ../development/python-modules/pylondonair { };
+
   pylookyloo = callPackage ../development/python-modules/pylookyloo { };
 
   pylpsd = callPackage ../development/python-modules/pylpsd { };
