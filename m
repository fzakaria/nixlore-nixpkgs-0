From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] yardstick: init at 0.17.0
Date: Sun, 15 Nov 2026 03:09:17 +0000
Message-ID: <588454.patch.b652f728d3b1@nixpkgs.nixlore.dev>
In-Reply-To: <588454@nixpkgs.nixlore.dev>
References: <588454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588454/commits/b652f728d3b11369149369a176532467608b7efb
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tool to compare vulnerability scanners results

https://github.com/anchore/yardstick
---
 pkgs/by-name/ya/yardstick/package.nix | 51 +++++++++++++++++++++++++++
 1 file changed, 51 insertions(+)
 create mode 100644 pkgs/by-name/ya/yardstick/package.nix

diff --git a/pkgs/by-name/ya/yardstick/package.nix b/pkgs/by-name/ya/yardstick/package.nix
new file mode 100644
index 000000000000..0856e5538f28
--- /dev/null
+++ b/pkgs/by-name/ya/yardstick/package.nix
@@ -0,0 +1,51 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  nix-update-script,
+  versionCheckHook,
+  writableTmpDirAsHomeHook,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "yardstick";
+  version = "0.17.0";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "anchore";
+    repo = "yardstick";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-7YCR1cVW9YRjA4BSkCRiIZb/iy2upi+BhHG7EwnrrG8=";
+  };
+
+  vendorHash = "sha256-y0U/H6Grk2s2+Sb/5lRTgv8a2Ttnqo2eEKISB+eF4K0=";
+
+  subPackages = [ "cmd/yardstick" ];
+
+  ldflags = [
+    "-s"
+    "-X=main.version=${finalAttrs.version}"
+    "-X=main.gitCommit=${finalAttrs.src.rev}"
+    "-X=main.buildDate=1970-01-01T00:00:00Z"
+    "-X=main.gitDescription=${finalAttrs.src.rev}"
+  ];
+
+  nativeCheckInputs = [ writableTmpDirAsHomeHook ];
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
+  doInstallCheck = true;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Tool to compare vulnerability scanners results";
+    homepage = "https://github.com/anchore/yardstick";
+    changelog = "https://github.com/anchore/yardstick/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ fab ];
+    mainProgram = "yardstick";
+  };
+})
