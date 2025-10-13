From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 20/21] python3Packages.sslpsk-pmd3: init at 1.0.3
Date: Mon, 13 Oct 2025 03:47:57 +0000
Message-ID: <451546.patch.64a83be1b4a1@nixpkgs.nixlore.dev>
In-Reply-To: <451546@nixpkgs.nixlore.dev>
References: <451546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451546/commits/64a83be1b4a14f70cec9073f02e6ee62cd059053
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/sslpsk-pmd3/default.nix    | 53 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 55 insertions(+)
 create mode 100644 pkgs/development/python-modules/sslpsk-pmd3/default.nix

diff --git a/pkgs/development/python-modules/sslpsk-pmd3/default.nix b/pkgs/development/python-modules/sslpsk-pmd3/default.nix
new file mode 100644
index 000000000000..e65aca82a7f9
--- /dev/null
+++ b/pkgs/development/python-modules/sslpsk-pmd3/default.nix
@@ -0,0 +1,53 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  openssl,
+  pytestCheckHook,
+  setuptools,
+  setuptools-scm,
+}:
+
+buildPythonPackage rec {
+  pname = "sslpsk-pmd3";
+  version = "1.0.3";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "doronz88";
+    repo = "sslpsk-pmd3";
+    tag = "v${version}";
+    hash = "sha256-ZOPrMZhtHIpE7QMEYGti+ZjqVv93jzb74rG5Fwhjgyw=";
+  };
+
+  build-system = [
+    setuptools
+    setuptools-scm
+  ];
+
+  buildInputs = [
+    openssl
+  ];
+
+  pythonImportsCheck = [ "sslpsk_pmd3" ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+  ];
+
+  preCheck = ''
+    # import from $out
+    mv sslpsk_pmd3 src
+  '';
+
+  # tests are dysfunctional
+  doCheck = false;
+
+  meta = {
+    changelog = "https://github.com/doronz88/sslpsk-pmd3/releases/tag/${src.tag}";
+    description = "Adds TLS-PSK support to the Python ssl package";
+    homepage = "https://github.com/doronz88/sslpsk-pmd3";
+    license = lib.licenses.asl20;
+    maintainers = [ lib.maintainers.dotlambda ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 5420d3e06bf1..56384a32704c 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -17654,6 +17654,8 @@ self: super: with self; {
 
   sslib = callPackage ../development/python-modules/sslib { };
 
+  sslpsk-pmd3 = callPackage ../development/python-modules/sslpsk-pmd3 { };
+
   ssort = callPackage ../development/python-modules/ssort { };
 
   sss = callPackage ../development/python-modules/sss { };
