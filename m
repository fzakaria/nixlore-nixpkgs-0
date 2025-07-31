From: "06kellyjac" <dev@j-k.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/10] python3Packages.nemollm: init at 0.3.5
Date: Thu, 31 Jul 2025 12:36:41 +0000
Message-ID: <429835.patch.7dabefbe2b6e@nixpkgs.nixlore.dev>
In-Reply-To: <429835@nixpkgs.nixlore.dev>
References: <429835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429835/commits/7dabefbe2b6ec9d95e05a7271b7bc8712f9d03c8
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/nemollm/default.nix        | 52 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 54 insertions(+)
 create mode 100644 pkgs/development/python-modules/nemollm/default.nix

diff --git a/pkgs/development/python-modules/nemollm/default.nix b/pkgs/development/python-modules/nemollm/default.nix
new file mode 100644
index 000000000000..890e2541e163
--- /dev/null
+++ b/pkgs/development/python-modules/nemollm/default.nix
@@ -0,0 +1,52 @@
+{
+  lib,
+  buildPythonPackage,
+  pythonOlder,
+  fetchPypi,
+
+  requests,
+  requests-futures,
+  requests-toolbelt,
+  tqdm,
+}:
+
+buildPythonPackage rec {
+  pname = "nemollm";
+  version = "0.3.5";
+  disabled = pythonOlder "3.6";
+  format = "wheel";
+
+  src = fetchPypi {
+    inherit pname format version;
+    dist = "py3";
+    python = "py3";
+    hash = "sha256-3jli2C1VfOXz13MUQ2G4l6GBAouOG735SATv+GXurYg=";
+  };
+
+  propagatedBuildInputs = [
+    requests
+    requests-futures
+    requests-toolbelt
+    tqdm
+  ];
+
+  pythonImportsCheck = [ "nemollm" ];
+
+  meta = {
+    description = "Python client library for the NeMo LLM API";
+    homepage = "https://pypi.org/project/nemollm/";
+    # license isn't visible in pypi currently
+    # first ever release had MIT license in the description
+    # https://pypi.org/project/nemollm/0.1.0/
+    # and has been confirmed as MIT by NVIDIA employees in the Garak discord
+    # https://github.com/NixOS/nixpkgs/pull/429835#issuecomment-3155683784
+    license = lib.licenses.mit;
+    sourceProvenance = [
+      # python wheel
+      lib.sourceTypes.binaryNativeCode
+    ];
+    maintainers = with lib.maintainers; [
+      jk
+    ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 2506f72098c2..af09d1f17149 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -10413,6 +10413,8 @@ self: super: with self; {
 
   nebula3-python = callPackage ../development/python-modules/nebula3-python { };
 
+  nemollm = callPackage ../development/python-modules/nemollm { };
+
   nemosis = callPackage ../development/python-modules/nemosis { };
 
   nengo = callPackage ../development/python-modules/nengo { };
