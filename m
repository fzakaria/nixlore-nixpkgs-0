From: "Jamie Magee" <jamie.magee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] python3Packages.uplink: init at 0.10.0
Date: Wed, 27 Aug 2025 04:05:16 +0000
Message-ID: <437379.patch.0bf8e76a206f@nixpkgs.nixlore.dev>
In-Reply-To: <437379@nixpkgs.nixlore.dev>
References: <437379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437379/commits/0bf8e76a206f491e3d8b96ed0a3d27ab0c4bab61
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/uplink/default.nix         | 64 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 66 insertions(+)
 create mode 100644 pkgs/development/python-modules/uplink/default.nix

diff --git a/pkgs/development/python-modules/uplink/default.nix b/pkgs/development/python-modules/uplink/default.nix
new file mode 100644
index 000000000000..4020d8e0b9d5
--- /dev/null
+++ b/pkgs/development/python-modules/uplink/default.nix
@@ -0,0 +1,64 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  hatchling,
+  requests,
+  six,
+  uritemplate,
+  pytestCheckHook,
+  pytest-mock,
+  aiohttp,
+  marshmallow,
+  pydantic,
+  pytest-asyncio,
+  pytest-twisted,
+  twisted,
+  pythonOlder,
+}:
+
+buildPythonPackage rec {
+  pname = "uplink";
+  version = "0.10.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "prkumar";
+    repo = "uplink";
+    tag = "v${version}";
+    hash = "sha256-gI7oHLyC6a5s3jhgG5jj+7q495seMSyUV4XVAp1URTA=";
+  };
+
+  build-system = [ hatchling ];
+
+  dependencies = [
+    requests
+    six
+    uritemplate
+  ];
+
+  optional-dependencies = {
+    aiohttp = [ aiohttp ];
+    marshmallow = [ marshmallow ];
+    pydantic = [ pydantic ];
+    twisted = [ twisted ];
+  };
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    pytest-mock
+    pytest-asyncio
+    pytest-twisted
+  ]
+  ++ lib.flatten (lib.attrValues optional-dependencies);
+
+  pythonImportsCheck = [ "uplink" ];
+
+  meta = {
+    description = "Declarative HTTP client for Python";
+    homepage = "https://github.com/prkumar/uplink";
+    changelog = "https://github.com/prkumar/uplink/releases/tag/${src.tag}";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.jamiemagee ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 57f028e1f2fe..f51349c78d3d 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -19331,6 +19331,8 @@ self: super: with self; {
 
   uplc = callPackage ../development/python-modules/uplc { };
 
+  uplink = callPackage ../development/python-modules/uplink { };
+
   upnpy = callPackage ../development/python-modules/upnpy { };
 
   uproot = callPackage ../development/python-modules/uproot { };
