From: "Jannik" <jannik@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] python3Packages.smpp-twisted3: init at 0.8
Date: Mon, 26 Oct 2026 07:33:01 +0000
Message-ID: <579111.patch.0b8f8ab95f8b@nixpkgs.nixlore.dev>
In-Reply-To: <579111@nixpkgs.nixlore.dev>
References: <579111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579111/commits/0b8f8ab95f8b209b8c3ebc5af21fbba748d4535d
X-GitHub-Login: jeyemwey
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
index 000000000000..94266aabd924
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
+  # Tests fail with darwin sandbox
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
+    maintainers = with lib.maintainers; [ jeyemwey ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index ead198d529d3..28a20f8109d3 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -19511,6 +19511,8 @@ self: super: with self; {
 
   smpp-pdu = callPackage ../development/python-modules/smpp-pdu { };
 
+  smpp-twisted3 = callPackage ../development/python-modules/smpp-twisted3 { };
+
   smpplib = callPackage ../development/python-modules/smpplib { };
 
   smtpdfix = callPackage ../development/python-modules/smtpdfix { };
