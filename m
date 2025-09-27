From: "Fabian Affolter" <fabian@affolter-engineering.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python313Packages.busylight-core: init at 0.15.2
Date: Sat, 27 Sep 2025 21:37:31 +0000
Message-ID: <446775.patch.a11e8d076eea@nixpkgs.nixlore.dev>
In-Reply-To: <446775@nixpkgs.nixlore.dev>
References: <446775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446775/commits/a11e8d076eeaca3edcff35e1df1840564c377c9d
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Library for interacting programmatically with USB-connected LED lights

https://github.com/JnyJny/busylight-core
---
 .../python-modules/busylight-core/default.nix | 52 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 54 insertions(+)
 create mode 100644 pkgs/development/python-modules/busylight-core/default.nix

diff --git a/pkgs/development/python-modules/busylight-core/default.nix b/pkgs/development/python-modules/busylight-core/default.nix
new file mode 100644
index 000000000000..def730c0f6b9
--- /dev/null
+++ b/pkgs/development/python-modules/busylight-core/default.nix
@@ -0,0 +1,52 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  hidapi,
+  loguru,
+  pyserial,
+  pytest-asyncio,
+  pytestCheckHook,
+  uv-build,
+}:
+
+buildPythonPackage rec {
+  pname = "busylight-core";
+  version = "0.15.2";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "JnyJny";
+    repo = "busylight-core";
+    tag = "v${version}";
+    hash = "sha256-r7mAKD/uodY5RRklYL6u2HTdcU+rt6taTpBkTB/Sv9Y=";
+  };
+
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace-fail "uv_build>=0.7.19,<0.8" "uv_build"
+  '';
+
+  build-system = [ uv-build ];
+
+  dependencies = [
+    hidapi
+    loguru
+    pyserial
+  ];
+
+  nativeCheckInputs = [
+    pytest-asyncio
+    pytestCheckHook
+  ];
+
+  pythonImportsCheck = [ "busylight_core" ];
+
+  meta = {
+    description = "Library for interacting programmatically with USB-connected LED lights";
+    homepage = "https://github.com/JnyJny/busylight-core";
+    changelog = "https://github.com/JnyJny/busylight-core/blob/${src.tag}/CHANGELOG.md";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ fab ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 57a9b0966e50..e02b7b88a96c 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2252,6 +2252,8 @@ self: super: with self; {
 
   bundlewrap-teamvault = callPackage ../development/python-modules/bundlewrap-teamvault { };
 
+  busylight-core = callPackage ../development/python-modules/busylight-core { };
+
   busylight-for-humans = callPackage ../development/python-modules/busylight-for-humans { };
 
   busypie = callPackage ../development/python-modules/busypie { };
