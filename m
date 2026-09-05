From: "Jamie Magee" <jamie.magee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.python-hotspring: init at 2.1.0
Date: Sat, 05 Sep 2026 06:09:12 +0000
Message-ID: <560124.patch.5b86ed435b2c@nixpkgs.nixlore.dev>
In-Reply-To: <560124@nixpkgs.nixlore.dev>
References: <560124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560124/commits/5b86ed435b2c93adc8597b9df27876986b10a0ca
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-hotspring/default.nix              | 56 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 58 insertions(+)
 create mode 100644 pkgs/development/python-modules/python-hotspring/default.nix

diff --git a/pkgs/development/python-modules/python-hotspring/default.nix b/pkgs/development/python-modules/python-hotspring/default.nix
new file mode 100644
index 000000000000..e36264caf8ba
--- /dev/null
+++ b/pkgs/development/python-modules/python-hotspring/default.nix
@@ -0,0 +1,56 @@
+{
+  lib,
+  aiohttp,
+  aresponses,
+  awesomeversion,
+  buildPythonPackage,
+  fetchFromGitHub,
+  poetry-core,
+  pyprojectVersionPatchHook,
+  pytest-asyncio,
+  pytest-cov-stub,
+  pytestCheckHook,
+  python-backoff,
+  yarl,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "python-hotspring";
+  version = "2.1.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "Moustachauve";
+    repo = "python-hotspring";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-TE/Gp2jXHjm3iSdh6aGg9ieT+OISype5CYTp17SdVxs=";
+  };
+
+  build-system = [ poetry-core ];
+
+  nativeBuildInputs = [ pyprojectVersionPatchHook ];
+
+  dependencies = [
+    aiohttp
+    awesomeversion
+    python-backoff
+    yarl
+  ];
+
+  nativeCheckInputs = [
+    aresponses
+    pytest-asyncio
+    pytest-cov-stub
+    pytestCheckHook
+  ];
+
+  pythonImportsCheck = [ "hotspring" ];
+
+  meta = {
+    description = "Asynchronous Python client for Hot Spring Connected Spa Kit 2";
+    homepage = "https://github.com/Moustachauve/python-hotspring";
+    changelog = "https://github.com/Moustachauve/python-hotspring/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.jamiemagee ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index c08adde847c4..9dee78387308 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -16864,6 +16864,8 @@ self: super: with self; {
 
   python-hosts = callPackage ../development/python-modules/python-hosts { };
 
+  python-hotspring = callPackage ../development/python-modules/python-hotspring { };
+
   python-hpilo = callPackage ../development/python-modules/python-hpilo { };
 
   python-http-client = callPackage ../development/python-modules/python-http-client { };
