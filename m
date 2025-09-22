From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.smpp-twisted3: init at 0.8
Date: Mon, 22 Sep 2025 12:56:10 +0000
Message-ID: <445219.patch.70ccbb6d143b@nixpkgs.nixlore.dev>
In-Reply-To: <445219@nixpkgs.nixlore.dev>
References: <445219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445219/commits/70ccbb6d143bab2815b587a2757621494f8ee49d
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/smpp-twisted3/default.nix  | 75 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 77 insertions(+)
 create mode 100644 pkgs/development/python-modules/smpp-twisted3/default.nix

diff --git a/pkgs/development/python-modules/smpp-twisted3/default.nix b/pkgs/development/python-modules/smpp-twisted3/default.nix
new file mode 100644
index 000000000000..ef7ae1954707
--- /dev/null
+++ b/pkgs/development/python-modules/smpp-twisted3/default.nix
@@ -0,0 +1,75 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  stdenv,
+  writeScript,
+
+  # Build system and deps
+  setuptools,
+  twisted,
+  smpp-pdu,
+
+  # Tests
+  pytestCheckHook,
+  mock,
+  pyopenssl,
+  service-identity,
+}:
+
+buildPythonPackage rec {
+  pname = "smpp-twisted3";
+  version = "0.8";
+  format = "setuptools";
+
+  src = fetchFromGitHub {
+    owner = "jookies";
+    repo = "smpp.twisted";
+    rev = "c9b266f54e44e7aff964b64cfb05ca1ecbcd7710"; # v0.8
+    hash = "sha256-Uz5f4RCHE4+XTe0jBWVDfinWTHNvrf9jXvsM9ad00uk=";
+  };
+
+  __darwinAllowLocalNetworking = true;
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    twisted
+    smpp-pdu
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    pyopenssl
+    mock
+    service-identity
+  ];
+
+  # Tests fail with sandbox
+  doCheck = !(stdenv.hostPlatform.isDarwin);
+
+  passthru.updateScript = writeScript "update-${pname}" ''
+    #!/usr/bin/env nix-shell
+    #!nix-shell -i bash -p yq git common-updater-scripts perl
+
+    tmpdir="$(mktemp -d)"
+    git clone --depth=1 "${src.gitRepoUrl}" "$tmpdir"
+
+    pushd "$tmpdir"
+    newVersion=$(yq -r '.version|ltrimstr("v")' nfpm.yaml | tr -d '\n')
+    newRevision=$(git show -s --pretty='format:%H')
+    popd
+
+    rm -rf "$tmpdir"
+    update-source-version --rev="$newRevision" "python3Packages.${pname}" "$newVersion"
+    perl -pe 's/^(.*rev.*=.*# v)([\d\.]+)$/''${1}'"''${newVersion}"'/' \
+      -i 'pkgs/development/python-modules/${pname}/default.nix'
+  '';
+
+  meta = {
+    description = "SMPP 3.4 client built on Twisted";
+    homepage = "https://pypi.org/project/smpp.twisted3";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ flokli ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 2ceb25f28a56..9cfff84fba90 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -16955,6 +16955,8 @@ self: super: with self; {
 
   smpp-pdu = callPackage ../development/python-modules/smpp-pdu { };
 
+  smpp-twisted3 = callPackage ../development/python-modules/smpp-twisted3 { };
+
   smpplib = callPackage ../development/python-modules/smpplib { };
 
   smtpdfix = callPackage ../development/python-modules/smtpdfix { };
