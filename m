From: "Heitor Augusto" <44377258+HeitorAugustoLN@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.sam2: init at 1.1.0
Date: Tue, 09 Dec 2025 03:41:19 +0000
Message-ID: <469168.patch.31aaf4b42c39@nixpkgs.nixlore.dev>
In-Reply-To: <469168@nixpkgs.nixlore.dev>
References: <469168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469168/commits/31aaf4b42c391ab12e3c97c90719b2994860a4e9
X-GitHub-Login: HeitorAugustoLN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/sam2/default.nix           | 51 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 53 insertions(+)
 create mode 100644 pkgs/development/python-modules/sam2/default.nix

diff --git a/pkgs/development/python-modules/sam2/default.nix b/pkgs/development/python-modules/sam2/default.nix
new file mode 100644
index 000000000000..a59d1aa189ec
--- /dev/null
+++ b/pkgs/development/python-modules/sam2/default.nix
@@ -0,0 +1,51 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  setuptools,
+  torch,
+  hydra-core,
+  iopath,
+  numpy,
+  pillow,
+  torchvision,
+  tqdm,
+}:
+buildPythonPackage rec {
+  pname = "sam2";
+  version = "1.1.0";
+  pyproject = true;
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-fg6iUtQ8ENhT46z84LV3CsaDwwSBvW3jETAOnUT0W3Q=";
+  };
+
+  build-system = [
+    setuptools
+    torch
+  ];
+
+  pythonImportsCheck = [ "sam2" ];
+
+  dependencies = [
+    hydra-core
+    iopath
+    numpy
+    pillow
+    torch
+    torchvision
+    tqdm
+  ];
+
+  meta = {
+    description = "SAM 2: Segment Anything in Images and Videos";
+    homepage = "http://pypi.org/project/sam2";
+    license = with lib.licenses; [
+      bsd3
+      asl20
+    ];
+    maintainers = with lib.maintainers; [ HeitorAugustoLN ];
+    platforms = lib.platforms.all;
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index e8ef24a53722..7967996fec67 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -16673,6 +16673,8 @@ self: super: with self; {
 
   salmon-mail = callPackage ../development/python-modules/salmon-mail { };
 
+  sam2 = callPackage ../development/python-modules/sam2 { };
+
   samarium = callPackage ../development/python-modules/samarium { };
 
   samplerate = callPackage ../development/python-modules/samplerate { inherit (pkgs) libsamplerate; };
