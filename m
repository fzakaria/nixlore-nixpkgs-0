From: "Birk Skyum" <birk.skyum@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] armpc-firmware: init at 0.1.0
Date: Sun, 29 Nov 2026 20:51:28 +0000
Message-ID: <595217.patch.cf0270b45bb5@nixpkgs.nixlore.dev>
In-Reply-To: <595217@nixpkgs.nixlore.dev>
References: <595217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595217/commits/cf0270b45bb5a3a2f8141e0992b989893249fee3
X-GitHub-Login: birkskyum
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ar/armpc-firmware/package.nix | 71 ++++++++++++++++++++++
 1 file changed, 71 insertions(+)
 create mode 100644 pkgs/by-name/ar/armpc-firmware/package.nix

diff --git a/pkgs/by-name/ar/armpc-firmware/package.nix b/pkgs/by-name/ar/armpc-firmware/package.nix
new file mode 100644
index 000000000000..63fcd6c43199
--- /dev/null
+++ b/pkgs/by-name/ar/armpc-firmware/package.nix
@@ -0,0 +1,71 @@
+{
+  lib,
+  python3Packages,
+  fetchFromGitHub,
+  _7zz,
+  innoextract,
+  msitools,
+  zstd,
+  nix-update-script,
+  testers,
+}:
+
+python3Packages.buildPythonApplication (finalAttrs: {
+  pname = "armpc-firmware";
+  version = "0.1.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "birkskyum";
+    repo = "armpc-firmware";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-Bsbol9hLYkWELhXIQtq1wMPJdFwghBz7r1268kH4RII=";
+  };
+
+  build-system = [
+    python3Packages.setuptools
+  ];
+
+  makeWrapperArgs = [
+    "--prefix"
+    "PATH"
+    ":"
+    (lib.makeBinPath [
+      _7zz
+      innoextract
+      msitools
+      zstd
+    ])
+  ];
+
+  nativeCheckInputs = [
+    python3Packages.unittestCheckHook
+  ];
+
+  unittestFlags = [
+    "-s"
+    "tests"
+    "-v"
+  ];
+
+  pythonImportsCheck = [
+    "armpc_firmware"
+  ];
+
+  passthru = {
+    tests.version = testers.testVersion {
+      package = finalAttrs.finalPackage;
+    };
+    updateScript = nix-update-script { };
+  };
+
+  meta = {
+    description = "Install missing ARM PC firmware from OEM driver packs and Windows Update";
+    homepage = "https://github.com/birkskyum/armpc-firmware";
+    changelog = "https://github.com/birkskyum/armpc-firmware/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ birkskyum ];
+    mainProgram = "armpc-firmware";
+    platforms = lib.platforms.unix;
+  };
+})
