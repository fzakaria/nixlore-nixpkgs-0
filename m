From: "chemonke" <chemonke@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.selfies: init at 2.2.0
Date: Tue, 01 Sep 2026 11:36:18 +0000
Message-ID: <558766.patch.3e8bce5d5829@nixpkgs.nixlore.dev>
In-Reply-To: <558766@nixpkgs.nixlore.dev>
References: <558766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558766/commits/3e8bce5d582973554c6865b6c524cd6bcfdf9847
X-GitHub-Login: chemonke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Ross George <mrrosspgeorge@gmail.com>
---
 .../python-modules/selfies/default.nix        | 41 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 43 insertions(+)
 create mode 100644 pkgs/development/python-modules/selfies/default.nix

diff --git a/pkgs/development/python-modules/selfies/default.nix b/pkgs/development/python-modules/selfies/default.nix
new file mode 100644
index 000000000000..5787ebc79080
--- /dev/null
+++ b/pkgs/development/python-modules/selfies/default.nix
@@ -0,0 +1,41 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  pytestCheckHook,
+  rdkit,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "selfies";
+  version = "2.2.0";
+  pyproject = true;
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "the-matter-lab";
+    repo = "selfies";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-XYMzMhu/lzgmk2ek2Wd8T6hCPK/cfTTim+Al+nxMuaE=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [ ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    rdkit
+  ];
+
+  pythonImportsCheck = [ "selfies" ];
+
+  meta = {
+    description = "Robust representation of semantically constrained graphs, in particular for molecules in chemistry";
+    homepage = "https://github.com/the-matter-lab/selfies";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ chemonke ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 9849ea8c5224..3dccf0515e8b 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -18681,6 +18681,8 @@ self: super: with self; {
 
   selenium-wire-roadtx = callPackage ../development/python-modules/selenium-wire-roadtx { };
 
+  selfies = callPackage ../development/python-modules/selfies { };
+
   semantic-version = callPackage ../development/python-modules/semantic-version { };
 
   semaphore-bot = callPackage ../development/python-modules/semaphore-bot { };
