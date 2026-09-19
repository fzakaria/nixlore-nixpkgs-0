From: "Chris Moultrie" <821688+tebriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.pywiim: init at 2.3.7
Date: Sat, 19 Sep 2026 15:37:50 +0000
Message-ID: <564967.patch.93fba70c6818@nixpkgs.nixlore.dev>
In-Reply-To: <564967@nixpkgs.nixlore.dev>
References: <564967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564967/commits/93fba70c681818e474def381cf974cbda2add1cb
X-GitHub-Login: tebriel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pywiim/default.nix         | 77 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 79 insertions(+)
 create mode 100644 pkgs/development/python-modules/pywiim/default.nix

diff --git a/pkgs/development/python-modules/pywiim/default.nix b/pkgs/development/python-modules/pywiim/default.nix
new file mode 100644
index 000000000000..feeebe007f26
--- /dev/null
+++ b/pkgs/development/python-modules/pywiim/default.nix
@@ -0,0 +1,77 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  pytestCheckHook,
+  setuptools,
+
+  # deps
+  aiohttp,
+  pydantic,
+  async-upnp-client,
+  m3u8,
+  mutagen,
+
+  # dev dependencies
+  pytest-asyncio,
+  pytest-cov-stub,
+  pytest-xdist,
+  pyyaml,
+
+  # optional deps
+  mcp,
+}:
+buildPythonPackage (finalAttrs: {
+  pname = "pywiim";
+  version = "2.3.7";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "mjcumming";
+    repo = "pywiim";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-ORAC/94C8Q/ASr8qZmRQg2tlc46G4nLJg9+EHgJwGQ0=";
+  };
+
+  build-system = [
+    setuptools
+  ];
+
+  dependencies = [
+    aiohttp
+    async-upnp-client
+    m3u8
+    mutagen
+    pydantic
+  ];
+
+  optional-dependencies = {
+    mcp = [
+      mcp
+    ]
+    ++ mcp.optional-dependencies.cli;
+  };
+
+  nativeCheckInputs = [
+    pytestCheckHook
+
+    # dev dependencies
+    pytest-asyncio
+    pytest-cov-stub
+    pytest-xdist
+    pyyaml
+  ]
+  ++ finalAttrs.passthru.optional-dependencies.mcp;
+
+  pythonImportsCheck = [ "pywiim" ];
+
+  meta = {
+    changelog = "https://github.com/mjcumming/pywiim/blob/v${finalAttrs.src.tag}/CHANGELOG.md";
+    description = "Python library for WiiM/LinkPlay device communication";
+    homepage = "https://github.com/mjcumming/pywiim";
+    license = lib.licenses.mit;
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [ tebriel ];
+    mainProgram = "wiim-discover";
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index febbc1d6d4a9..dec71e248ebf 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -17561,6 +17561,8 @@ self: super: with self; {
     protobuf = protobuf6;
   };
 
+  pywiim = callPackage ../development/python-modules/pywiim { };
+
   pywikibot = callPackage ../development/python-modules/pywikibot { };
 
   pywilight = callPackage ../development/python-modules/pywilight { };
