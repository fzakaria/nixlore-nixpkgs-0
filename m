From: "Jairo Llopis" <jairo@moduon.team>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.fowl: init at 25.10.0
Date: Tue, 16 Dec 2025 09:46:38 +0000
Message-ID: <471307.patch.e75823c44877@nixpkgs.nixlore.dev>
In-Reply-To: <471307@nixpkgs.nixlore.dev>
References: <471307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471307/commits/e75823c448779fd1afb5aa02ead8e84087197fb3
X-GitHub-Login: yajo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/fowl/default.nix           | 73 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 75 insertions(+)
 create mode 100644 pkgs/development/python-modules/fowl/default.nix

diff --git a/pkgs/development/python-modules/fowl/default.nix b/pkgs/development/python-modules/fowl/default.nix
new file mode 100644
index 000000000000..8a701960dcf7
--- /dev/null
+++ b/pkgs/development/python-modules/fowl/default.nix
@@ -0,0 +1,73 @@
+{
+  attrs,
+  buildPythonPackage,
+  click,
+  fetchFromGitHub,
+  hatchling,
+  humanize,
+  lib,
+  magic-wormhole,
+  msgpack,
+  pytest-twisted,
+  pytestCheckHook,
+  rich,
+  setuptools,
+  six,
+  twisted,
+}:
+buildPythonPackage rec {
+  pname = "fowl";
+  version = "25.10.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "meejah";
+    repo = "fowl";
+    tag = version;
+    hash = "sha256-HWe7/2Kem4rinFFqM8rlUh35w2VDhHwoPWypz/klyN0=";
+  };
+
+  build-system = [
+    hatchling
+    setuptools
+  ];
+
+  dependencies = [
+    attrs
+    click
+    humanize
+    magic-wormhole
+    magic-wormhole.optional-dependencies.dilation
+    msgpack
+    rich
+    six
+    twisted
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    pytest-twisted
+  ];
+
+  # TODO Enable
+  doCheck = false;
+
+  # ipaddress is part of Python stdlib since 3.3
+  pythonRemoveDeps = [ "ipaddress" ];
+
+  pythonImportsCheck = [ "fowl" ];
+
+  installCheckPhase = ''
+    runHook preInstallCheck
+    $out/bin/fowl --help | grep Usage
+    runHook postInstallCheck
+  '';
+
+  meta = {
+    description = "Forward over Wormhole: stream connections over magic-wormhole Dilation connections";
+    homepage = "https://github.com/meejah/fowl";
+    license = lib.licenses.mit;
+    mainProgram = "fowl";
+    maintainers = with lib.maintainers; [ yajo ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index cd681c56e654..0b812525f4ce 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5872,6 +5872,8 @@ self: super: with self; {
 
   fountains = callPackage ../development/python-modules/fountains { };
 
+  fowl = callPackage ../development/python-modules/fowl { };
+
   foxdot = callPackage ../development/python-modules/foxdot { };
 
   fpdf = callPackage ../development/python-modules/fpdf { };
