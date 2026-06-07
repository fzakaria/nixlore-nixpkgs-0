From: "Jamie Magee" <jamie.magee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.data-grand-lyon-ha: init at 0.8.0
Date: Sun, 07 Jun 2026 03:28:55 +0000
Message-ID: <529010.patch.89b172dfa90c@nixpkgs.nixlore.dev>
In-Reply-To: <529010@nixpkgs.nixlore.dev>
References: <529010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529010/commits/89b172dfa90c57a19c10927704b092d9172fb5b4
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../data-grand-lyon-ha/default.nix            | 41 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 43 insertions(+)
 create mode 100644 pkgs/development/python-modules/data-grand-lyon-ha/default.nix

diff --git a/pkgs/development/python-modules/data-grand-lyon-ha/default.nix b/pkgs/development/python-modules/data-grand-lyon-ha/default.nix
new file mode 100644
index 000000000000..bfac2ea79d02
--- /dev/null
+++ b/pkgs/development/python-modules/data-grand-lyon-ha/default.nix
@@ -0,0 +1,41 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromCodeberg,
+  hatchling,
+  aiohttp,
+  pytest-asyncio,
+  pytestCheckHook,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "data-grand-lyon-ha";
+  version = "0.8.0";
+  pyproject = true;
+
+  src = fetchFromCodeberg {
+    owner = "Crocmagnon";
+    repo = "data_grand_lyon_ha";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-Wpn3Ou8Cm+h5uyROw+6weDYyZHvLXLNpW3aIyKnUueE=";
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
+  pythonImportsCheck = [ "data_grand_lyon_ha" ];
+
+  meta = {
+    description = "Python library to retrieve data from Grand Lyon open data platform, for Home Assistant";
+    homepage = "https://codeberg.org/Crocmagnon/data_grand_lyon_ha";
+    changelog = "https://codeberg.org/Crocmagnon/data_grand_lyon_ha/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.jamiemagee ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 89ca0b58fe5f..6997cb51ee79 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -3624,6 +3624,8 @@ self: super: with self; {
 
   dask-yarn = callPackage ../development/python-modules/dask-yarn { };
 
+  data-grand-lyon-ha = callPackage ../development/python-modules/data-grand-lyon-ha { };
+
   databackend = callPackage ../development/python-modules/databackend { };
 
   databases = callPackage ../development/python-modules/databases { };
