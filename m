From: "06kellyjac" <dev@j-k.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/10] python3Packages.nvidia-riva-clients: init at 2.19.0
Date: Thu, 31 Jul 2025 12:36:42 +0000
Message-ID: <429835.patch.6169285aa1b8@nixpkgs.nixlore.dev>
In-Reply-To: <429835@nixpkgs.nixlore.dev>
References: <429835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429835/commits/6169285aa1b8f18a312106556d0e28c5265e0590
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../nvidia-riva-client/default.nix            | 63 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 65 insertions(+)
 create mode 100644 pkgs/development/python-modules/nvidia-riva-client/default.nix

diff --git a/pkgs/development/python-modules/nvidia-riva-client/default.nix b/pkgs/development/python-modules/nvidia-riva-client/default.nix
new file mode 100644
index 000000000000..26711cec0688
--- /dev/null
+++ b/pkgs/development/python-modules/nvidia-riva-client/default.nix
@@ -0,0 +1,63 @@
+{
+  lib,
+  buildPythonPackage,
+  pythonOlder,
+  fetchFromGitHub,
+
+  setuptools,
+  wheel,
+
+  grpcio,
+  grpcio-tools,
+
+  unittestCheckHook,
+}:
+
+let
+  version = "2.19.0";
+  # update with package
+  commonProtosSrc = fetchFromGitHub {
+    owner = "nvidia-riva";
+    repo = "common";
+    rev = "aca81234f8cd62898463742849738bf07a0d4dbb";
+    hash = "sha256-7UylSj6jZuk9RitTtb6iTfdpvQWkTskIm5gBpD2wLaY=";
+  };
+in
+buildPythonPackage {
+  pname = "nvidia-riva-client";
+  inherit version;
+  disabled = pythonOlder "3.7";
+  format = "setuptools";
+
+  src = fetchFromGitHub {
+    owner = "nvidia-riva";
+    repo = "python-clients";
+    tag = "r${version}";
+    hash = "sha256-tDZoiHRzmqM6W6Q8FowmvNwWBJWQjwcLL0WEnUbnBDE=";
+  };
+
+  postPatch = ''
+    rm -rf common
+    ln -s ${commonProtosSrc} ./common
+  '';
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    grpcio
+    grpcio-tools
+  ];
+
+  # there is a tests dir but seemingly unused right now
+
+  pythonImportsCheck = [ "riva" ];
+
+  meta = {
+    description = "Riva Python client API and CLI utils";
+    homepage = "https://github.com/nvidia-riva/python-clients";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [
+      jk
+    ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index af09d1f17149..0aa8bd551388 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -10784,6 +10784,8 @@ self: super: with self; {
 
   nvidia-ml-py = callPackage ../development/python-modules/nvidia-ml-py { };
 
+  nvidia-riva-client = callPackage ../development/python-modules/nvidia-riva-client { };
+
   nwdiag = callPackage ../development/python-modules/nwdiag { };
 
   nxt-python = callPackage ../development/python-modules/nxt-python { };
