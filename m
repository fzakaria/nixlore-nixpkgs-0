From: "Rui Jiang" <me@ruijiang.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.endesive: init at 2.19.2
Date: Tue, 09 Dec 2025 06:44:22 +0000
Message-ID: <469203.patch.4a804f189bb8@nixpkgs.nixlore.dev>
In-Reply-To: <469203@nixpkgs.nixlore.dev>
References: <469203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469203/commits/4a804f189bb8e597f0a6fb196db53e665d679abc
X-GitHub-Login: ruiiiijiiiiang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/endesive/default.nix       | 62 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 64 insertions(+)
 create mode 100644 pkgs/development/python-modules/endesive/default.nix

diff --git a/pkgs/development/python-modules/endesive/default.nix b/pkgs/development/python-modules/endesive/default.nix
new file mode 100644
index 000000000000..f448d34accb7
--- /dev/null
+++ b/pkgs/development/python-modules/endesive/default.nix
@@ -0,0 +1,62 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  asn1crypto,
+  cryptography,
+  certifi,
+  pytz,
+  lxml,
+  pillow,
+  pykcs11,
+  requests,
+  paramiko,
+}:
+
+buildPythonPackage rec {
+  pname = "endesive";
+  version = "2.19.2";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "m32";
+    repo = "endesive";
+    rev = "v${version}";
+    hash = "sha256-two1W4mmHL5HV8k+skpa6X/KcaLx78Y6WSlazW75sRo=";
+  };
+
+  nativeBuildInputs = [
+    setuptools
+  ];
+
+  propagatedBuildInputs = [
+    asn1crypto
+    cryptography
+    certifi
+    pytz
+  ];
+
+  passthru.optional-dependencies = {
+    full = [
+      lxml
+      pillow
+      pykcs11
+      requests
+      paramiko
+    ];
+  };
+
+  doCheck = false;
+
+  pythonImportsCheck = [
+    "endesive"
+  ];
+
+  meta = {
+    description = "Library for digital signing and verification of digital signatures in mail, PDF and XML documents";
+    homepage = "https://github.com/m32/endesive";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ ruiiiijiiiiang ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index e8ef24a53722..0fdab4b30b89 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4859,6 +4859,8 @@ self: super: with self; {
 
   encodec = callPackage ../development/python-modules/encodec { };
 
+  endesive = callPackage ../development/python-modules/endesive { };
+
   energyflip-client = callPackage ../development/python-modules/energyflip-client { };
 
   energyflow = callPackage ../development/python-modules/energyflow { };
