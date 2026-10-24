From: "Atemu" <git@atemu.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.cysystemd: init at 2.0.5
Date: Sat, 24 Oct 2026 18:24:42 +0000
Message-ID: <578420.patch.ec22f92e7967@nixpkgs.nixlore.dev>
In-Reply-To: <578420@nixpkgs.nixlore.dev>
References: <578420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578420/commits/ec22f92e7967050a5582698b6120d7c859c9ec99
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/cysystemd/default.nix      | 50 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 52 insertions(+)
 create mode 100644 pkgs/development/python-modules/cysystemd/default.nix

diff --git a/pkgs/development/python-modules/cysystemd/default.nix b/pkgs/development/python-modules/cysystemd/default.nix
new file mode 100644
index 000000000000..1c70c3633af5
--- /dev/null
+++ b/pkgs/development/python-modules/cysystemd/default.nix
@@ -0,0 +1,50 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  cython,
+  pkgs,
+  nix-update-script,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "cysystemd";
+  version = "2.0.5";
+  pyproject = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "mosquito";
+    repo = "cysystemd";
+    tag = finalAttrs.version;
+    hash = "sha256-4B+/RLjKjirJsJYvvXlIVNWh5XMn1n05cvuUY/+hUPo=";
+  };
+
+  postPatch = ''
+    substituteInPlace cysystemd/__init__.py --replace-fail '(2, 0, 1)' '(2, 0, 5)'
+  '';
+
+  build-system = [
+    setuptools
+    cython
+  ];
+
+  buildInputs = with pkgs; [
+    systemd
+  ];
+
+  pythonImportsCheck = [
+    "cysystemd"
+  ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Systemd wrapper on Cython";
+    homepage = "https://github.com/mosquito/cysystemd";
+    changelog = "https://github.com/mosquito/cysystemd/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 0535fa386992..f58826f35545 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -3977,6 +3977,8 @@ self: super: with self; {
 
   cysignals = callPackage ../development/python-modules/cysignals { };
 
+  cysystemd = callPackage ../development/python-modules/cysystemd { };
+
   cython = callPackage ../development/python-modules/cython { };
 
   cython-test-exception-raiser =
