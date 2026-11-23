From: "Jamie Magee" <jamie.magee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.sensecap-lorawan: init at 1.0.0
Date: Mon, 23 Nov 2026 21:29:18 +0000
Message-ID: <592274.patch.c75cbd8195c8@nixpkgs.nixlore.dev>
In-Reply-To: <592274@nixpkgs.nixlore.dev>
References: <592274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592274/commits/c75cbd8195c8608968d88d9d0b9f839a50ad313e
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../sensecap-lorawan/default.nix              | 54 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 56 insertions(+)
 create mode 100644 pkgs/development/python-modules/sensecap-lorawan/default.nix

diff --git a/pkgs/development/python-modules/sensecap-lorawan/default.nix b/pkgs/development/python-modules/sensecap-lorawan/default.nix
new file mode 100644
index 000000000000..5ec2fdc08197
--- /dev/null
+++ b/pkgs/development/python-modules/sensecap-lorawan/default.nix
@@ -0,0 +1,54 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  lorawan-connection,
+  pyprojectVersionPatchHook,
+  pytest-asyncio,
+  pytestCheckHook,
+  uv-build,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "sensecap-lorawan";
+  version = "1.0.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "balloob";
+    repo = "sensecap-lorawan";
+    tag = finalAttrs.version;
+    hash = "sha256-gx3sVhvW2bGkYNcrRbuPgm3YPzXFCaH5+nkeI98YWb8=";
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
+  dependencies = [ lorawan-connection ];
+
+  optional-dependencies = {
+    inherit (lorawan-connection.optional-dependencies) chirpstack tts;
+  };
+
+  nativeCheckInputs = [
+    pytest-asyncio
+    pytestCheckHook
+  ];
+
+  pythonImportsCheck = [ "sensecap_lorawan" ];
+
+  meta = {
+    description = "SenseCAP LoRaWAN device models and command-line reader";
+    homepage = "https://github.com/balloob/sensecap-lorawan";
+    changelog = "https://github.com/balloob/sensecap-lorawan/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.asl20;
+    maintainers = [ lib.maintainers.jamiemagee ];
+    mainProgram = "sensecap-lorawan";
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 0e6afa846804..967b114048f9 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -19188,6 +19188,8 @@ self: super: with self; {
 
   sense-energy = callPackage ../development/python-modules/sense-energy { };
 
+  sensecap-lorawan = callPackage ../development/python-modules/sensecap-lorawan { };
+
   sensirion-ble = callPackage ../development/python-modules/sensirion-ble { };
 
   sensor-state-data = callPackage ../development/python-modules/sensor-state-data { };
