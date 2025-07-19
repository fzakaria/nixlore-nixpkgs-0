From: "Jamie Magee" <jamie.magee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python313Packages.lacrosse-view: init at 1.1.1
Date: Sat, 19 Jul 2025 03:12:16 +0000
Message-ID: <426559.patch.b4fd6df395c1@nixpkgs.nixlore.dev>
In-Reply-To: <426559@nixpkgs.nixlore.dev>
References: <426559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426559/commits/b4fd6df395c13f86f0050632f6e118431ed399e9
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/lacrosse-view/default.nix  | 46 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 48 insertions(+)
 create mode 100644 pkgs/development/python-modules/lacrosse-view/default.nix

diff --git a/pkgs/development/python-modules/lacrosse-view/default.nix b/pkgs/development/python-modules/lacrosse-view/default.nix
new file mode 100644
index 000000000000..a85ec9be666e
--- /dev/null
+++ b/pkgs/development/python-modules/lacrosse-view/default.nix
@@ -0,0 +1,46 @@
+{
+  lib,
+  aiohttp,
+  aiozoneinfo,
+  buildPythonPackage,
+  fetchFromGitHub,
+  pydantic,
+  pythonOlder,
+  setuptools,
+}:
+
+buildPythonPackage rec {
+  pname = "lacrosse-view";
+  version = "1.1.1";
+  pyproject = true;
+
+  disabled = pythonOlder "3.6";
+
+  src = fetchFromGitHub {
+    owner = "IceBotYT";
+    repo = "lacrosse_view";
+    tag = "v${version}";
+    hash = "sha256-fIeVRqGEL79pOl/zAk3nrrgOgfvlujjK3sFfPVWfUxM=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    aiohttp
+    aiozoneinfo
+    pydantic
+  ];
+
+  # No tests
+  doCheck = false;
+
+  pythonImportsCheck = [ "lacrosse_view" ];
+
+  meta = {
+    description = "Client for retrieving data from the La Crosse View cloud";
+    homepage = "https://github.com/IceBotYT/lacrosse_view";
+    changelog = "https://github.com/IceBotYT/lacrosse_view/releases/tag/v${version}";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.jamiemagee ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index d231cd21957d..8a30902e46a3 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -7781,6 +7781,8 @@ self: super: with self; {
 
   laces = callPackage ../development/python-modules/laces { };
 
+  lacrosse-view = callPackage ../development/python-modules/lacrosse-view { };
+
   lacuscore = callPackage ../development/python-modules/lacuscore { };
 
   lakeside = callPackage ../development/python-modules/lakeside { };
