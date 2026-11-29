From: "Birk Skyum" <birk.skyum@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] wudrivers: init at 0.2.1
Date: Sun, 29 Nov 2026 14:32:59 +0000
Message-ID: <595058.patch.1685e494f49e@nixpkgs.nixlore.dev>
In-Reply-To: <595058@nixpkgs.nixlore.dev>
References: <595058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595058/commits/1685e494f49e1a36a5fcda486ffd927bc4f6a810
X-GitHub-Login: birkskyum
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Antigravity (Gemini)
---
 pkgs/by-name/wu/wudrivers/package.nix | 67 +++++++++++++++++++++++++++
 1 file changed, 67 insertions(+)
 create mode 100644 pkgs/by-name/wu/wudrivers/package.nix

diff --git a/pkgs/by-name/wu/wudrivers/package.nix b/pkgs/by-name/wu/wudrivers/package.nix
new file mode 100644
index 000000000000..6461d3a7f765
--- /dev/null
+++ b/pkgs/by-name/wu/wudrivers/package.nix
@@ -0,0 +1,67 @@
+{
+  lib,
+  python3Packages,
+  fetchFromGitHub,
+  cabextract,
+  zstd,
+  nix-update-script,
+  testers,
+}:
+
+python3Packages.buildPythonApplication (finalAttrs: {
+  pname = "wudrivers";
+  version = "0.2.1";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "birkskyum";
+    repo = "wudrivers";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-Cxz+KVExoPxtkkmXur6a3uSo3tW4i6WUFojfDoy+QkY=";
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
+      cabextract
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
+    "wudrivers"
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
+    description = "Download Windows Update driver bundles and install device-tree firmware";
+    homepage = "https://github.com/birkskyum/wudrivers";
+    changelog = "https://github.com/birkskyum/wudrivers/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ birkskyum ];
+    mainProgram = "wudrivers";
+    platforms = lib.platforms.unix;
+  };
+})
