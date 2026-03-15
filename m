From: "Karl Beecken" <karl@beecken.berlin>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.teltasync: init at 0.2.0
Date: Sun, 15 Mar 2026 18:25:08 +0000
Message-ID: <500170.patch.f8013bd38378@nixpkgs.nixlore.dev>
In-Reply-To: <500170@nixpkgs.nixlore.dev>
References: <500170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500170/commits/f8013bd38378d5d8808d42c8031603330835c3e8
X-GitHub-Login: karlbeecken
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/teltasync/default.nix      | 52 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 54 insertions(+)
 create mode 100644 pkgs/development/python-modules/teltasync/default.nix

diff --git a/pkgs/development/python-modules/teltasync/default.nix b/pkgs/development/python-modules/teltasync/default.nix
new file mode 100644
index 000000000000..6aa1a4781183
--- /dev/null
+++ b/pkgs/development/python-modules/teltasync/default.nix
@@ -0,0 +1,52 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromCodeberg,
+  aiohttp,
+  pydantic,
+  uv-build,
+  pytestCheckHook,
+  pytest-asyncio,
+  syrupy,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "teltasync";
+  version = "0.2.0";
+  pyproject = true;
+
+  src = fetchFromCodeberg {
+    owner = "dmho";
+    repo = "teltasync";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-skTJyWkDplgGJ5al6YMVnFAo1Js1yc5ViKUiPm9hhJg=";
+  };
+
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace-fail "uv_build>=0.10.2,<0.11.0" "uv_build"
+  '';
+
+  build-system = [ uv-build ];
+
+  dependencies = [
+    aiohttp
+    pydantic
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    pytest-asyncio
+    syrupy
+  ];
+
+  pythonImportsCheck = [ "teltasync" ];
+
+  meta = {
+    description = "Async, typed API client for Teltonika routers, built for Home Assistant";
+    homepage = "https://codeberg.org/dmho/teltasync";
+    changelog = "https://codeberg.org/dmho/teltasync/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.asl20;
+    maintainers = [ lib.maintainers.karlbeecken ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 8b03b3ec7a11..30699625dd8b 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -18944,6 +18944,8 @@ self: super: with self; {
 
   tellduslive = callPackage ../development/python-modules/tellduslive { };
 
+  teltasync = callPackage ../development/python-modules/teltasync { };
+
   temescal = callPackage ../development/python-modules/temescal { };
 
   temperusb = callPackage ../development/python-modules/temperusb { };
