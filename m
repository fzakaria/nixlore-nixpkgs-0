From: "Jamie Magee" <jamie.magee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.electrolux-group-developer-sdk: init at 0.7.0
Date: Thu, 26 Nov 2026 19:30:06 +0000
Message-ID: <593781.patch.0957c9541c84@nixpkgs.nixlore.dev>
In-Reply-To: <593781@nixpkgs.nixlore.dev>
References: <593781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593781/commits/0957c9541c84081aa73fad5f5b988de9731c3363
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../default.nix                               | 54 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  4 ++
 2 files changed, 58 insertions(+)
 create mode 100644 pkgs/development/python-modules/electrolux-group-developer-sdk/default.nix

diff --git a/pkgs/development/python-modules/electrolux-group-developer-sdk/default.nix b/pkgs/development/python-modules/electrolux-group-developer-sdk/default.nix
new file mode 100644
index 000000000000..2a29fc03b36f
--- /dev/null
+++ b/pkgs/development/python-modules/electrolux-group-developer-sdk/default.nix
@@ -0,0 +1,54 @@
+{
+  lib,
+  aiohttp,
+  aioresponses,
+  buildPythonPackage,
+  fetchFromGitHub,
+  freezegun,
+  poetry-core,
+  pydantic,
+  pyjwt,
+  pytest-asyncio,
+  pytestCheckHook,
+  tzdata,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "electrolux-group-developer-sdk";
+  version = "0.7.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "electrolux-oss";
+    repo = "electrolux-group-developer-sdk";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-fUZFHV5PKyTehHq6PMtXOgvFm2m1OoY3Bw7XBf6Xxio=";
+  };
+
+  build-system = [ poetry-core ];
+
+  dependencies = [
+    aiohttp
+    pydantic
+    pyjwt
+    tzdata
+  ];
+
+  nativeCheckInputs = [
+    # Upstream uses the aioresponses-ng fork for the same mocking API.
+    aioresponses
+    freezegun
+    pytest-asyncio
+    pytestCheckHook
+  ];
+
+  pythonImportsCheck = [ "electrolux_group_developer_sdk" ];
+
+  meta = {
+    description = "Asynchronous Python client for the Electrolux Developer Portal API";
+    homepage = "https://github.com/electrolux-oss/electrolux-group-developer-sdk";
+    changelog = "https://github.com/electrolux-oss/electrolux-group-developer-sdk/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.asl20;
+    maintainers = [ lib.maintainers.jamiemagee ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index b7121237a7df..e9f074563dac 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5589,6 +5589,10 @@ self: super: with self; {
 
   electrickiwi-api = callPackage ../development/python-modules/electrickiwi-api { };
 
+  electrolux-group-developer-sdk =
+    callPackage ../development/python-modules/electrolux-group-developer-sdk
+      { };
+
   electrum-aionostr = callPackage ../development/python-modules/electrum-aionostr { };
 
   electrum-ecc = callPackage ../development/python-modules/electrum-ecc { };
