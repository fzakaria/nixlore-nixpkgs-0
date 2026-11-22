From: "Jamie Magee" <jamie.magee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.hydropeak-opendata: init at 0.3.0
Date: Sun, 22 Nov 2026 23:26:16 +0000
Message-ID: <591902.patch.1c31afd2aef3@nixpkgs.nixlore.dev>
In-Reply-To: <591902@nixpkgs.nixlore.dev>
References: <591902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591902/commits/1c31afd2aef3861ffd6c765b3fcd73041a34fd71
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../hydropeak-opendata/default.nix            | 45 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 47 insertions(+)
 create mode 100644 pkgs/development/python-modules/hydropeak-opendata/default.nix

diff --git a/pkgs/development/python-modules/hydropeak-opendata/default.nix b/pkgs/development/python-modules/hydropeak-opendata/default.nix
new file mode 100644
index 000000000000..5dccfbd11eb2
--- /dev/null
+++ b/pkgs/development/python-modules/hydropeak-opendata/default.nix
@@ -0,0 +1,45 @@
+{
+  lib,
+  aiohttp,
+  buildPythonPackage,
+  fetchFromGitHub,
+  hatchling,
+  pytest-aiohttp,
+  pytest-asyncio,
+  pytestCheckHook,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "hydropeak-opendata";
+  version = "0.3.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "Beat-YT";
+    repo = "hydropeak-opendata";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-09f8SjY3OEYU3PkOHFjsUmqKNw+hCi/ZY56f7UjZ7w0=";
+  };
+
+  build-system = [ hatchling ];
+
+  dependencies = [ aiohttp ];
+
+  nativeCheckInputs = [
+    pytest-aiohttp
+    pytest-asyncio
+    pytestCheckHook
+  ];
+
+  pythonImportsCheck = [ "hydropeak_opendata" ];
+
+  __darwinAllowLocalNetworking = true;
+
+  meta = {
+    description = "Asynchronous client for Hydro-Quebec peak events open data";
+    homepage = "https://github.com/Beat-YT/hydropeak-opendata";
+    changelog = "https://github.com/Beat-YT/hydropeak-opendata/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.jamiemagee ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index a6c7a7b0cc87..b1d72ff23865 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -8253,6 +8253,8 @@ self: super: with self; {
 
   hydrogram = callPackage ../development/python-modules/hydrogram { };
 
+  hydropeak-opendata = callPackage ../development/python-modules/hydropeak-opendata { };
+
   hydrus-api = callPackage ../development/python-modules/hydrus-api { };
 
   hypchat = callPackage ../development/python-modules/hypchat { };
