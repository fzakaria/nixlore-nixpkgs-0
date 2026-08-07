From: "Jamie Magee" <jamie.magee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.vizaio: init at 0.6.1
Date: Fri, 07 Aug 2026 16:14:34 +0000
Message-ID: <550231.patch.12e92179e9fb@nixpkgs.nixlore.dev>
In-Reply-To: <550231@nixpkgs.nixlore.dev>
References: <550231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550231/commits/12e92179e9fb5b87f588243811eb64428fedcc2b
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/vizaio/default.nix         | 63 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 65 insertions(+)
 create mode 100644 pkgs/development/python-modules/vizaio/default.nix

diff --git a/pkgs/development/python-modules/vizaio/default.nix b/pkgs/development/python-modules/vizaio/default.nix
new file mode 100644
index 000000000000..b00960091256
--- /dev/null
+++ b/pkgs/development/python-modules/vizaio/default.nix
@@ -0,0 +1,63 @@
+{
+  lib,
+  aiohttp,
+  aioresponses,
+  buildPythonPackage,
+  fetchFromGitHub,
+  hatchling,
+  platformdirs,
+  pyprojectVersionPatchHook,
+  pytest-asyncio,
+  pytestCheckHook,
+  rich,
+  tomlkit,
+  typer,
+  zeroconf,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "vizaio";
+  version = "0.6.1";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "raman325";
+    repo = "vizaio";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-u0ZHSHzkGna9ajmV7V3n8YKPuI598acnXhIEBXvnU2I=";
+  };
+
+  nativeBuildInputs = [ pyprojectVersionPatchHook ];
+
+  build-system = [ hatchling ];
+
+  dependencies = [ aiohttp ];
+
+  optional-dependencies = {
+    cli = [
+      platformdirs
+      rich
+      tomlkit
+      typer
+    ];
+    discovery = [ zeroconf ];
+  };
+
+  nativeCheckInputs = [
+    aioresponses
+    pytest-asyncio
+    pytestCheckHook
+  ]
+  ++ lib.concatAttrValues finalAttrs.passthru.optional-dependencies;
+
+  pythonImportsCheck = [ "vizaio" ];
+
+  meta = {
+    description = "Modern async Python client and CLI for Vizio SmartCast devices";
+    homepage = "https://github.com/raman325/vizaio";
+    changelog = "https://github.com/raman325/vizaio/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.jamiemagee ];
+    mainProgram = "vizaio";
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 28bc163dd195..0aa468b91a12 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -22255,6 +22255,8 @@ self: super: with self; {
     inherit (pkgs.libsForQt5) wrapQtAppsHook;
   };
 
+  vizaio = callPackage ../development/python-modules/vizaio { };
+
   vl-convert-python = callPackage ../development/python-modules/vl-convert-python {
     inherit (pkgs) protobuf;
   };
