From: "Luflosi" <luflosi@luflosi.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.stqdm: init at 0.0.5
Date: Sun, 31 Aug 2025 16:53:41 +0000
Message-ID: <438959.patch.933032acb476@nixpkgs.nixlore.dev>
In-Reply-To: <438959@nixpkgs.nixlore.dev>
References: <438959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438959/commits/933032acb4766dca99a1e0301f495202f7155b2e
X-GitHub-Login: Luflosi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/Wirg/stqdm
---
 .../python-modules/stqdm/default.nix          | 45 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 47 insertions(+)
 create mode 100644 pkgs/development/python-modules/stqdm/default.nix

diff --git a/pkgs/development/python-modules/stqdm/default.nix b/pkgs/development/python-modules/stqdm/default.nix
new file mode 100644
index 000000000000..31cde5325c70
--- /dev/null
+++ b/pkgs/development/python-modules/stqdm/default.nix
@@ -0,0 +1,45 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  poetry-core,
+  streamlit,
+  tqdm,
+  pytestCheckHook,
+}:
+
+buildPythonPackage rec {
+  pname = "stqdm";
+  version = "0.0.5";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "Wirg";
+    repo = "stqdm";
+    tag = "v${version}";
+    hash = "sha256-3ws5Naj1QMc4N6AcWvkQ/7+csyX0cxuW6nta+NtE+44=";
+  };
+
+  build-system = [
+    setuptools
+    poetry-core
+  ];
+
+  dependencies = [
+    tqdm
+    streamlit
+  ];
+
+  nativeCheckInputs = [ pytestCheckHook ];
+
+  pythonImportsCheck = [ "stqdm" ];
+
+  meta = {
+    homepage = "https://github.com/Wirg/stqdm";
+    changelog = "https://github.com/Wirg/stqdm/releases/tag/${src.tag}";
+    description = "Simplest way to handle a progress bar in streamlit app";
+    maintainers = with lib.maintainers; [ Luflosi ];
+    license = lib.licenses.asl20;
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 0093d6ac9ec1..923cc2d8fe24 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -17577,6 +17577,8 @@ self: super: with self; {
 
   stp = toPythonModule (pkgs.stp.override { python3 = self.python; });
 
+  stqdm = callPackage ../development/python-modules/stqdm { };
+
   stransi = callPackage ../development/python-modules/stransi { };
 
   strategies = callPackage ../development/python-modules/strategies { };
