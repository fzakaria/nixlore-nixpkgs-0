From: "Jamie Magee" <jamie.magee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.okokscale: init at 0.0.5
Date: Mon, 23 Nov 2026 05:44:43 +0000
Message-ID: <591978.patch.f3ca447f5d92@nixpkgs.nixlore.dev>
In-Reply-To: <591978@nixpkgs.nixlore.dev>
References: <591978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591978/commits/f3ca447f5d927f84139da5b6ef5880a1d5fdda68
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/okokscale/default.nix      | 57 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 59 insertions(+)
 create mode 100644 pkgs/development/python-modules/okokscale/default.nix

diff --git a/pkgs/development/python-modules/okokscale/default.nix b/pkgs/development/python-modules/okokscale/default.nix
new file mode 100644
index 000000000000..a1635f3f847b
--- /dev/null
+++ b/pkgs/development/python-modules/okokscale/default.nix
@@ -0,0 +1,57 @@
+{
+  lib,
+  bleak,
+  bluetooth-sensor-state-data,
+  buildPythonPackage,
+  fetchFromGitHub,
+  hatch-vcs,
+  hatchling,
+  pytest-asyncio,
+  pytestCheckHook,
+  pythonOlder,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "okokscale";
+  version = "0.0.5";
+  pyproject = true;
+
+  disabled = pythonOlder "3.14";
+
+  src = fetchFromGitHub {
+    owner = "rrooggiieerr";
+    repo = "okokscale.py";
+    tag = finalAttrs.version;
+    hash = "sha256-nLPV1vTKWWZ/e19/WWxSDeYdYP42MjhMhN8IzrztigI=";
+  };
+
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace-fail "hatchling>=1.32.4" "hatchling"
+  '';
+
+  build-system = [
+    hatch-vcs
+    hatchling
+  ];
+
+  dependencies = [
+    bleak
+    bluetooth-sensor-state-data
+  ];
+
+  nativeCheckInputs = [
+    pytest-asyncio
+    pytestCheckHook
+  ];
+
+  pythonImportsCheck = [ "okokscale" ];
+
+  meta = {
+    description = "Library for parsing OKOK scale BLE advertisements";
+    homepage = "https://github.com/rrooggiieerr/okokscale.py";
+    changelog = "https://github.com/rrooggiieerr/okokscale.py/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.asl20;
+    maintainers = [ lib.maintainers.jamiemagee ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index a6c7a7b0cc87..54071ff4fbb0 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -12673,6 +12673,8 @@ self: super: with self; {
 
   oinker = callPackage ../development/python-modules/oinker { };
 
+  okokscale = callPackage ../development/python-modules/okokscale { };
+
   okonomiyaki = callPackage ../development/python-modules/okonomiyaki { };
 
   okta = callPackage ../development/python-modules/okta { };
