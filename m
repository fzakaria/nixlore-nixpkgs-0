From: "Jamie Magee" <jamie.magee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.marantz-rs232: init at 2.1.1
Date: Mon, 23 Nov 2026 05:19:31 +0000
Message-ID: <591970.patch.39dcb30745f6@nixpkgs.nixlore.dev>
In-Reply-To: <591970@nixpkgs.nixlore.dev>
References: <591970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591970/commits/39dcb30745f6da00e279344c66ab9f7145f87232
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/marantz-rs232/default.nix  | 52 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 54 insertions(+)
 create mode 100644 pkgs/development/python-modules/marantz-rs232/default.nix

diff --git a/pkgs/development/python-modules/marantz-rs232/default.nix b/pkgs/development/python-modules/marantz-rs232/default.nix
new file mode 100644
index 000000000000..982168122d12
--- /dev/null
+++ b/pkgs/development/python-modules/marantz-rs232/default.nix
@@ -0,0 +1,52 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  pyprojectVersionPatchHook,
+  pytest-asyncio,
+  pytest-timeout,
+  pytestCheckHook,
+  serialx,
+  uv-build,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "marantz-rs232";
+  version = "2.1.1";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "home-assistant-libs";
+    repo = "marantz-rs232";
+    tag = finalAttrs.version;
+    hash = "sha256-t/3TQNvwwqwWkcKC3lEmM9iJK6vjJ5WgqvP1fbC82vI=";
+  };
+
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace-fail "uv_build>=0.8.4,<0.9.0" "uv_build>=0.8.4"
+  '';
+
+  nativeBuildInputs = [ pyprojectVersionPatchHook ];
+
+  build-system = [ uv-build ];
+
+  dependencies = [ serialx ] ++ serialx.optional-dependencies.esphome;
+
+  nativeCheckInputs = [
+    pytest-asyncio
+    pytest-timeout
+    pytestCheckHook
+  ];
+
+  pythonImportsCheck = [ "marantz_rs232" ];
+
+  meta = {
+    description = "Async library to control Marantz receivers over RS232";
+    homepage = "https://github.com/home-assistant-libs/marantz-rs232";
+    changelog = "https://github.com/home-assistant-libs/marantz-rs232/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.jamiemagee ];
+    mainProgram = "marantz-rs232";
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index a6c7a7b0cc87..7aba6187ffb9 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -10670,6 +10670,8 @@ self: super: with self; {
 
   mapclassify = callPackage ../development/python-modules/mapclassify { };
 
+  marantz-rs232 = callPackage ../development/python-modules/marantz-rs232 { };
+
   mariadb = callPackage ../development/python-modules/mariadb { };
 
   marimo = callPackage ../development/python-modules/marimo { };
