From: =?utf-8?q?Attila_Ol=C3=A1h?= <attila@dorn.haus>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] python3Packages.pypac: init at 0.19.0
Date: Sun, 27 Sep 2026 18:36:02 +0000
Message-ID: <567590.patch.361f014286de@nixpkgs.nixlore.dev>
In-Reply-To: <567590@nixpkgs.nixlore.dev>
References: <567590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567590/commits/361f014286defcf104a09ae0b51343ff62c2be26
X-GitHub-Login: attilaolah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pypac/default.nix          | 61 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 63 insertions(+)
 create mode 100644 pkgs/development/python-modules/pypac/default.nix

diff --git a/pkgs/development/python-modules/pypac/default.nix b/pkgs/development/python-modules/pypac/default.nix
new file mode 100644
index 000000000000..8e62bc8c2847
--- /dev/null
+++ b/pkgs/development/python-modules/pypac/default.nix
@@ -0,0 +1,61 @@
+{
+  buildPythonPackage,
+  dukpy,
+  fetchFromGitHub,
+  lib,
+  pyobjc-framework-SystemConfiguration,
+  publicsuffixlist,
+  pytestCheckHook,
+  requests,
+  setuptools,
+  stdenv,
+  wheel,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "pypac";
+  version = "0.19.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "carsonyl";
+    repo = "pypac";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-GOqLeZgyvXXXbz9raLhhmgFfmd4zDPvA/R8kG2lBp9Y=";
+  };
+
+  build-system = [
+    setuptools
+    wheel
+  ];
+
+  dependencies = [
+    dukpy
+    publicsuffixlist
+    requests
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [ pyobjc-framework-SystemConfiguration ];
+
+  nativeCheckInputs = [ pytestCheckHook ];
+
+  disabledTests = [
+    # Require DNS lookups.
+    "test_isResolvable"
+    "test_isInNet"
+    "test_dnsResolve"
+    "test_dnsResolveEx"
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    # Requires a resolvable local hostname.
+    "test_myIpAddress"
+  ];
+
+  pythonImportsCheck = [ "pypac" ];
+
+  meta = {
+    description = "Proxy auto-config and auto-discovery for Python";
+    homepage = "https://github.com/carsonyl/pypac";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ attila ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index b5a782c1e362..c2ce759b2cac 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -16154,6 +16154,8 @@ self: super: with self; {
 
   pyoxipng = callPackage ../development/python-modules/pyoxipng { };
 
+  pypac = callPackage ../development/python-modules/pypac { };
+
   pypager = callPackage ../development/python-modules/pypager { };
 
   pypalazzetti = callPackage ../development/python-modules/pypalazzetti { };
