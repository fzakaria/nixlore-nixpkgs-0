From: "Bad3r" <github@unsigned.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.asn1_2: init at 2.8.0
Date: Mon, 24 Aug 2026 04:09:54 +0000
Message-ID: <555937.patch.02172b6373f1@nixpkgs.nixlore.dev>
In-Reply-To: <555937@nixpkgs.nixlore.dev>
References: <555937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555937/commits/02172b6373f199e623f0e7b0c64ad6b673c60f59
X-GitHub-Login: Bad3r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

python-asn1 3.0.0 changed Decoder.read() to recursively decode constructed elements into lists instead of returning
their raw content octets, Encoder.write() with Types.Constructed to re-encode each item of the value instead of
emitting pre-encoded octets verbatim, and Decoder.eof() to be relative to the whole input instead of the entered
container. Consumers written against the 2.x raw-octet API cannot be pointed at 3.x unchanged.

pyimg4 is the only consumer in tree: it pins asn1<3.0.0 upstream (m1stadev/PyIMG4#59) and has been marked broken since
asn1 was updated to 3.x. asn1 itself stays on 3.3.0 as the default.

Validation: nix-build -A python3Packages.asn1_2 (upstream tests/test_asn1.py pass on 3.12, 3.13, 3.14).

Assisted-by: Claude Code (claude-opus-5)
---
 pkgs/development/python-modules/asn1/2.nix | 42 ++++++++++++++++++++++
 pkgs/top-level/python-packages.nix         |  2 ++
 2 files changed, 44 insertions(+)
 create mode 100644 pkgs/development/python-modules/asn1/2.nix

diff --git a/pkgs/development/python-modules/asn1/2.nix b/pkgs/development/python-modules/asn1/2.nix
new file mode 100644
index 000000000000..d2591c4f9a06
--- /dev/null
+++ b/pkgs/development/python-modules/asn1/2.nix
@@ -0,0 +1,42 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  pytestCheckHook,
+  setuptools,
+}:
+
+buildPythonPackage rec {
+  pname = "asn1";
+  version = "2.8.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "andrivet";
+    repo = "python-asn1";
+    tag = "v${version}";
+    hash = "sha256-DLKfdQzYLhfaIEPPymTzRqj3+L/fsm5Jh8kqud/ezfw=";
+  };
+
+  build-system = [ setuptools ];
+
+  pythonRemoveDeps = [ "enum-compat" ];
+
+  nativeCheckInputs = [ pytestCheckHook ];
+
+  enabledTestPaths = [ "tests/test_asn1.py" ];
+
+  pythonImportsCheck = [ "asn1" ];
+
+  meta = {
+    description = "Python ASN.1 encoder and decoder";
+    longDescription = ''
+      Kept for consumers that cannot use asn1 3.x, where Decoder.read() returns
+      recursively decoded values for constructed tags instead of the raw contents.
+    '';
+    homepage = "https://github.com/andrivet/python-asn1";
+    changelog = "https://github.com/andrivet/python-asn1/blob/${src.tag}/CHANGELOG.rst";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ fab ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 268e12aa78c0..6420255f810e 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -1399,6 +1399,8 @@ self: super: with self; {
 
   asn1 = callPackage ../development/python-modules/asn1 { };
 
+  asn1_2 = callPackage ../development/python-modules/asn1/2.nix { };
+
   asn1ate = callPackage ../development/python-modules/asn1ate { };
 
   asn1crypto = callPackage ../development/python-modules/asn1crypto { };
