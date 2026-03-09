From: "Yifei Sun" <ysun@hey.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.gtfs-station-stop: init at 0.11.7
Date: Mon, 09 Mar 2026 20:39:52 +0000
Message-ID: <498348.patch.e154d105616a@nixpkgs.nixlore.dev>
In-Reply-To: <498348@nixpkgs.nixlore.dev>
References: <498348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498348/commits/e154d105616a3b715566e12b36bf09390bf9102a
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../gtfs-station-stop/default.nix             | 67 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 69 insertions(+)
 create mode 100644 pkgs/development/python-modules/gtfs-station-stop/default.nix

diff --git a/pkgs/development/python-modules/gtfs-station-stop/default.nix b/pkgs/development/python-modules/gtfs-station-stop/default.nix
new file mode 100644
index 000000000000..cd0f2c074a8c
--- /dev/null
+++ b/pkgs/development/python-modules/gtfs-station-stop/default.nix
@@ -0,0 +1,67 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  hatchling,
+  aiofiles,
+  aiohttp,
+  gtfs-realtime-bindings,
+  requests,
+  freezegun,
+  pytest-asyncio,
+  pytest-cov-stub,
+  pytest-httpserver,
+  pytestCheckHook,
+  python-dotenv,
+  syrupy,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "gtfs-station-stop";
+  version = "0.11.7";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "bcpearce";
+    repo = "gtfs-station-stop";
+    tag = finalAttrs.version;
+    hash = "sha256-Z9pOdLXcNGK1ng7qhzg2J7CvSoDIOczN4P5Es5F2cLs=";
+  };
+
+  build-system = [ hatchling ];
+
+  dependencies = [
+    aiofiles
+    aiohttp
+    gtfs-realtime-bindings
+    requests
+  ];
+
+  # both are added to deps but not used
+  pythonRemoveDeps = [
+    "asyncio-atexit"
+    "coverage-badge"
+  ];
+
+  __darwinAllowLocalNetworking = true;
+
+  nativeCheckInputs = [
+    freezegun
+    pytest-asyncio
+    pytest-cov-stub
+    pytest-httpserver
+    pytestCheckHook
+    python-dotenv
+    syrupy
+  ];
+
+  pythonImportsCheck = [ "gtfs_station_stop" ];
+
+  meta = {
+    description = "Python library for Reformatting GTFS data for Station Arrivals";
+    homepage = "https://github.com/bcpearce/gtfs-station-stop";
+    changelog = "https://github.com/bcpearce/gtfs-station-stop/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.stepbrobd ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 01d9a6cbedd2..d448db0fbed0 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -6757,6 +6757,8 @@ self: super: with self; {
 
   gtfs-realtime-bindings = callPackage ../development/python-modules/gtfs-realtime-bindings { };
 
+  gtfs-station-stop = callPackage ../development/python-modules/gtfs-station-stop { };
+
   gto = callPackage ../development/python-modules/gto { };
 
   gtts = callPackage ../development/python-modules/gtts { };
