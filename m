From: "VZstless" <i@vzstless.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mathics-scanner: init at 2.0.0
Date: Tue, 31 Mar 2026 01:24:59 +0000
Message-ID: <505154.patch.e5d686554035@nixpkgs.nixlore.dev>
In-Reply-To: <505154@nixpkgs.nixlore.dev>
References: <505154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505154/commits/e5d68655403521395143594aba2d34fd0686077d
X-GitHub-Login: VZstless
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/mathics-scanner/package.nix | 39 +++++++++++++++++++++
 1 file changed, 39 insertions(+)
 create mode 100644 pkgs/by-name/ma/mathics-scanner/package.nix

diff --git a/pkgs/by-name/ma/mathics-scanner/package.nix b/pkgs/by-name/ma/mathics-scanner/package.nix
new file mode 100644
index 000000000000..b85cc34090f7
--- /dev/null
+++ b/pkgs/by-name/ma/mathics-scanner/package.nix
@@ -0,0 +1,39 @@
+{
+  lib,
+  python3Packages,
+  fetchFromGitHub,
+  nix-update-script,
+}:
+
+python3Packages.buildPythonPackage (finalAttrs: {
+  pname = "mathics-scanner";
+  version = "2.0.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "Mathics3";
+    repo = "Mathics3-scanner";
+    tag = finalAttrs.version;
+    hash = "sha256-XxZ3h0BtqH+gKZDumrHa13IhZxXQ6ZI5htn6DIislMY=";
+  };
+
+  build-system = with python3Packages; [
+    setuptools
+  ];
+
+  dependencies = with python3Packages; [
+    chardet
+    click
+    pyyaml
+  ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Tokenizer, operator, character tables, and conversion routines for the Wolfram Language";
+    homepage = "https://github.com/Mathics3/Mathics3-scanner";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ VZstless ];
+    mainProgram = "mathics3-tokens";
+  };
+})
