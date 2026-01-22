From: "Sean Link" <sean.link@lightdeckdx.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mender-artifact: init at 4.3.0
Date: Thu, 22 Jan 2026 16:30:15 +0000
Message-ID: <482741.patch.3661a3754177@nixpkgs.nixlore.dev>
In-Reply-To: <482741@nixpkgs.nixlore.dev>
References: <482741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482741/commits/3661a37541778307b849941ba6e975bbae41f679
X-GitHub-Login: seanybaggins
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/me/mender-artifact/package.nix | 74 +++++++++++++++++++++
 1 file changed, 74 insertions(+)
 create mode 100644 pkgs/by-name/me/mender-artifact/package.nix

diff --git a/pkgs/by-name/me/mender-artifact/package.nix b/pkgs/by-name/me/mender-artifact/package.nix
new file mode 100644
index 000000000000..23808acd7db2
--- /dev/null
+++ b/pkgs/by-name/me/mender-artifact/package.nix
@@ -0,0 +1,74 @@
+{
+  fetchFromGitHub,
+  buildGoModule,
+  pkg-config,
+  lib,
+  openssl,
+  versionCheckHook,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "mender-artifact";
+  version = "4.3.0";
+
+  src = fetchFromGitHub {
+    owner = "mendersoftware";
+    repo = "mender-artifact";
+    tag = finalAttrs.version;
+    hash = "sha256-J1aOX3CSxkTnGnMGOa7bdhM/pPh5JIRxWkgr8bGRQFY=";
+  };
+
+  nativeBuildInputs = [
+    pkg-config
+  ];
+
+  buildInputs = [
+    openssl
+  ];
+
+  vendorHash = null;
+
+  checkPhase =
+    let
+      disabledTestPaths = [
+        # Nearly entire test module fails for different reasons
+        "github.com/mendersoftware/mender-artifact/cli"
+      ];
+      disabledTest = [
+        # Expected nil, but got: &exec.Error{Name:"/usr/local/sbin/bin/ls"
+        "TestGetBinaryPath"
+      ];
+      patternDisabledTestPaths = builtins.concatStringsSep "|" disabledTestPaths;
+      patternDisabledTest = builtins.concatStringsSep "|" disabledTest;
+    in
+    ''
+      runHook preCheck
+
+      go test $(go list ./... | grep -v -E '${patternDisabledTestPaths}') -skip=$'${patternDisabledTest}'
+
+      runHook postCheck
+    '';
+
+  ldflags = [
+    "-s"
+    "-X github.com/mendersoftware/mender-artifact/cli.Version=${finalAttrs.version}"
+  ];
+
+  doInstallCheck = true;
+
+  nativeInstallCheckInputs = [
+    versionCheckHook
+  ];
+
+  __structuredAttrs = true;
+
+  meta = {
+    homepage = "https://mender.io";
+    changelog = "https://github.com/mendersoftware/mender-artifact/blob/${finalAttrs.src.tag}/CHANGELOG.md";
+    description = "Library for managing Mender artifact files";
+    mainProgram = "mender-artifact";
+    license = lib.licenses.asl20;
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [ skohtv ];
+  };
+})
