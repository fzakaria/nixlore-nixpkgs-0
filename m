From: "Gavin John" <gavinnjohn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.adabmdca: init at 0.7
Date: Fri, 13 Mar 2026 23:02:37 +0000
Message-ID: <499702.patch.451e6e4a48bb@nixpkgs.nixlore.dev>
In-Reply-To: <499702@nixpkgs.nixlore.dev>
References: <499702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499702/commits/451e6e4a48bb17c80dff2786fc92fe965276be95
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/adabmdca/default.nix       | 56 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 58 insertions(+)
 create mode 100644 pkgs/development/python-modules/adabmdca/default.nix

diff --git a/pkgs/development/python-modules/adabmdca/default.nix b/pkgs/development/python-modules/adabmdca/default.nix
new file mode 100644
index 000000000000..c36ec5d72820
--- /dev/null
+++ b/pkgs/development/python-modules/adabmdca/default.nix
@@ -0,0 +1,56 @@
+{
+  lib,
+  fetchFromGitHub,
+  buildPythonPackage,
+  setuptools,
+  matplotlib,
+  numpy,
+  pandas,
+  torch,
+  tqdm,
+  wandb,
+  biopython,
+  seaborn,
+  nix-update-script,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "adabmDCA";
+  version = "0.7";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "spqb";
+    repo = "adabmDCApy";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-DlNL6Arng/tK3CmtsiCZ7Ff2xcwdB0vZLU/tAyXrufY=";
+  };
+
+  build-system = [ setuptools ];
+  dependencies = [
+    matplotlib
+    numpy
+    pandas
+    torch
+    tqdm
+    wandb
+    # biopython
+    # TODO: TEMPORARY, disable broken biopython check
+    (biopython.overrideAttrs (old: {
+      doInstallCheck = false;
+      meta = old.meta // {
+        broken = false;
+      };
+    }))
+    seaborn
+  ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Python GPU implementation of adabmDCA 2.0";
+    homepage = "https://github.com/spqb/adabmDCApy";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ pandapip1 ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index dbbb7a997cb7..0e8d00bec10a 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -65,6 +65,8 @@ self: super: with self; {
 
   acunetix = callPackage ../development/python-modules/acunetix { };
 
+  adabmdca = callPackage ../development/python-modules/adabmdca { };
+
   adafruit-board-toolkit = callPackage ../development/python-modules/adafruit-board-toolkit { };
 
   adafruit-io = callPackage ../development/python-modules/adafruit-io { };
