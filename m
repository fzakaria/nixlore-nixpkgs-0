From: "Letgamer" <alexstephan005@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] xsstrike: init at 3.1.6
Date: Thu, 06 Nov 2025 09:05:26 +0000
Message-ID: <459084.patch.e6434ba3fec6@nixpkgs.nixlore.dev>
In-Reply-To: <459084@nixpkgs.nixlore.dev>
References: <459084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459084/commits/e6434ba3fec6f3d9b18f3bbfcd6cfd0c51cd5980
X-GitHub-Login: Letgamer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xs/xsstrike/package.nix | 72 ++++++++++++++++++++++++++++
 1 file changed, 72 insertions(+)
 create mode 100644 pkgs/by-name/xs/xsstrike/package.nix

diff --git a/pkgs/by-name/xs/xsstrike/package.nix b/pkgs/by-name/xs/xsstrike/package.nix
new file mode 100644
index 000000000000..a385ae6857c1
--- /dev/null
+++ b/pkgs/by-name/xs/xsstrike/package.nix
@@ -0,0 +1,72 @@
+{
+  lib,
+  python3Packages,
+  fetchFromGitHub,
+  fetchpatch2,
+  nix-update-script,
+  versionCheckHook,
+}:
+
+python3Packages.buildPythonApplication rec {
+  pname = "xsstrike";
+  version = "3.1.6";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "s0md3v";
+    repo = "XSStrike";
+    tag = version;
+    hash = "sha256-6U0e9JkYYIt+APZ6B4+kNO/hcC3BAfrn+QXbCnLqpbs=";
+  };
+
+  __structuredAttrs = true;
+
+  patches = [
+    (fetchpatch2 {
+      # https://github.com/s0md3v/XSStrike/pull/435
+      url = "https://github.com/s0md3v/XSStrike/commit/101ad7d789583e3aa99461e864377b0683d4f29c.patch";
+      hash = "sha256-5ONL5nUyi/tEiINnVmmWbQd1vY8zNqS0ryFf/6k+7Lc=";
+    })
+  ];
+
+  build-system = [ python3Packages.setuptools ];
+
+  dependencies = with python3Packages; [
+    tld
+    fuzzywuzzy
+    requests
+  ];
+
+  postPatch = ''
+    substituteInPlace xsstrike.py \
+      --replace-fail "sys.path[0] + '/db/" "'$out/${python3Packages.python.sitePackages}/db/"
+    substituteInPlace core/wafDetector.py \
+      --replace-fail "sys.path[0] + '/db/" "'$out/${python3Packages.python.sitePackages}/db/"
+
+    substituteInPlace xsstrike.py \
+      --replace-fail 'v3.1.5' 'v${version}'
+  '';
+
+  postInstall = ''
+    mv $out/bin/xsstrike{.py,}
+  '';
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Most advanced XSS scanner";
+    homepage = "https://github.com/s0md3v/XSStrike";
+    license = with lib.licenses; [
+      gpl3Only
+      # sqlmap WAF rules
+      gpl2Plus
+      # retirejslib
+      asl20
+    ];
+    maintainers = with lib.maintainers; [ letgamer ];
+    mainProgram = "xsstrike";
+  };
+}
