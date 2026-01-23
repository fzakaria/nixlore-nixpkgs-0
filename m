From: "DESPsyched" <priyanshu.tripathi@deshaw.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.capirca: init at 2.0.9
Date: Fri, 23 Jan 2026 16:27:00 +0000
Message-ID: <483109.patch.f9c42be4df57@nixpkgs.nixlore.dev>
In-Reply-To: <483109@nixpkgs.nixlore.dev>
References: <483109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483109/commits/f9c42be4df579a906d1b1da574d06ce77450f507
X-GitHub-Login: DESPsyched
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/capirca/default.nix        | 73 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 75 insertions(+)
 create mode 100644 pkgs/development/python-modules/capirca/default.nix

diff --git a/pkgs/development/python-modules/capirca/default.nix b/pkgs/development/python-modules/capirca/default.nix
new file mode 100644
index 000000000000..00c1a3102941
--- /dev/null
+++ b/pkgs/development/python-modules/capirca/default.nix
@@ -0,0 +1,73 @@
+{
+  buildPythonPackage,
+  fetchFromGitHub,
+  fetchpatch,
+  lib,
+
+  # build system
+  setuptools,
+
+  # dependencies
+  absl-py,
+  ply,
+  pyyaml,
+
+  # test dependencies
+  pytestCheckHook,
+  six,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "capirca";
+  version = "2.0.9";
+  pyproject = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "google";
+    repo = "capirca";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-huCh7nKr8s6LJBE9LLOqGCdq9t7RON8TTBhs5ti9j58=";
+  };
+
+  patches = [
+    (fetchpatch {
+      url = "https://github.com/google/capirca/commit/9b16efdc2aa3df748c47ac0a5afe7d32b9467d14.patch";
+      hash = "sha256-9SagnIuwd/3xY/K77y+f/HJqyxRRzWvaBUnq4O2uXek=";
+    })
+    (fetchpatch {
+      url = "https://github.com/google/capirca/commit/e5bda6a0b0e8bb6d8c66ac8f4b17e93350266a81.patch";
+      hash = "sha256-vUbSaaPlDU5DpXbvOGXFachIQ2JRfNYpj0/80r67geM=";
+    })
+  ];
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    absl-py
+    ply
+    pyyaml
+  ];
+
+  pythonRemoveDeps = [
+    "mock" # unused dependency
+    "six" # test dependency
+  ];
+
+  pythonImportsCheck = [ "capirca" ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    six
+  ];
+
+  meta = {
+    description = "Multi-platform ACL generation system";
+    homepage = "https://github.com/google/capirca";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [
+      de11n
+      despsyched
+    ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 1f64756574ea..c7205f412d32 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2843,6 +2843,8 @@ self: super: with self; {
 
   capa = callPackage ../development/python-modules/capa { };
 
+  capirca = callPackage ../development/python-modules/capirca { };
+
   capstone = callPackage ../development/python-modules/capstone { inherit (pkgs) capstone; };
 
   capstone_4 = callPackage ../development/python-modules/capstone/4.nix {
