From: "Jamie Magee" <jamie.magee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.tonewinner-rs232: init at 1.2.2
Date: Sat, 05 Sep 2026 05:55:22 +0000
Message-ID: <560121.patch.39cbf926f613@nixpkgs.nixlore.dev>
In-Reply-To: <560121@nixpkgs.nixlore.dev>
References: <560121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560121/commits/39cbf926f613c0d1c51b2db355d728422d5010bf
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tonewinner-rs232/default.nix              | 43 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 45 insertions(+)
 create mode 100644 pkgs/development/python-modules/tonewinner-rs232/default.nix

diff --git a/pkgs/development/python-modules/tonewinner-rs232/default.nix b/pkgs/development/python-modules/tonewinner-rs232/default.nix
new file mode 100644
index 000000000000..1d8b06611e7a
--- /dev/null
+++ b/pkgs/development/python-modules/tonewinner-rs232/default.nix
@@ -0,0 +1,43 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  pytest-asyncio,
+  pytest-timeout,
+  pytestCheckHook,
+  serialx,
+  uv-build,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "tonewinner-rs232";
+  version = "1.2.2";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "emma-sg";
+    repo = "tonewinner-rs232";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-Zi7yjEv1GXBfETiHLs7RbQNk1z5jK35wHEs49/z/mjw=";
+  };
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
+  pythonImportsCheck = [ "tonewinner_rs232" ];
+
+  meta = {
+    description = "Async Python library for Tonewinner AV processors over RS232 serial";
+    homepage = "https://github.com/emma-sg/tonewinner-rs232";
+    changelog = "https://github.com/emma-sg/tonewinner-rs232/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.jamiemagee ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index c08adde847c4..362507521795 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -20808,6 +20808,8 @@ self: super: with self; {
 
   tomlrt = callPackage ../development/python-modules/tomlrt { };
 
+  tonewinner-rs232 = callPackage ../development/python-modules/tonewinner-rs232 { };
+
   toolz = callPackage ../development/python-modules/toolz { };
 
   toonapi = callPackage ../development/python-modules/toonapi { };
