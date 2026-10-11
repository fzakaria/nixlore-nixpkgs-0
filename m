From: "Jamie Magee" <jamie.magee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.energyflip-api-client: init at 0.3.0
Date: Sun, 11 Oct 2026 22:47:55 +0000
Message-ID: <572998.patch.379343bc3a3f@nixpkgs.nixlore.dev>
In-Reply-To: <572998@nixpkgs.nixlore.dev>
References: <572998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572998/commits/379343bc3a3ffa04fb8955ab46019aa9c1824513
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../energyflip-api-client/default.nix         | 48 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 50 insertions(+)
 create mode 100644 pkgs/development/python-modules/energyflip-api-client/default.nix

diff --git a/pkgs/development/python-modules/energyflip-api-client/default.nix b/pkgs/development/python-modules/energyflip-api-client/default.nix
new file mode 100644
index 000000000000..8a1908e84723
--- /dev/null
+++ b/pkgs/development/python-modules/energyflip-api-client/default.nix
@@ -0,0 +1,48 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  pythonOlder,
+  setuptools,
+  aiohttp,
+  yarl,
+  anyio,
+  pytestCheckHook,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "energyflip-api-client";
+  version = "0.3.0";
+  pyproject = true;
+
+  disabled = pythonOlder "3.12";
+
+  src = fetchFromGitHub {
+    owner = "DieEneSchrodinger";
+    repo = "energyflip-client";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-R8JEdU0z9sVNF/kMaQoKIHLFHR4W/B0YrXbSoYM/M8k=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    aiohttp
+    yarl
+  ];
+
+  nativeCheckInputs = [
+    anyio
+    pytestCheckHook
+  ];
+
+  pythonImportsCheck = [ "energyflip" ];
+
+  meta = {
+    description = "Client for EnergyFlip API";
+    homepage = "https://github.com/DieEneSchrodinger/energyflip-client";
+    changelog = "https://github.com/DieEneSchrodinger/energyflip-client/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.asl20;
+    maintainers = [ lib.maintainers.jamiemagee ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 46aabeeefd87..d62236f2bf10 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5569,6 +5569,8 @@ self: super: with self; {
 
   energieleser = callPackage ../development/python-modules/energieleser { };
 
+  energyflip-api-client = callPackage ../development/python-modules/energyflip-api-client { };
+
   energyflip-client = callPackage ../development/python-modules/energyflip-client { };
 
   energyflow = callPackage ../development/python-modules/energyflow { };
