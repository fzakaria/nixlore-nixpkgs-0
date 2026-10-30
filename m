From: "phanirithvij" <phanirithvij2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] swaptop: init at 1.0.6
Date: Fri, 30 Oct 2026 19:10:03 +0000
Message-ID: <581085.patch.6a65cd83448a@nixpkgs.nixlore.dev>
In-Reply-To: <581085@nixpkgs.nixlore.dev>
References: <581085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581085/commits/6a65cd83448a21b2c1df0106157722112e626866
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: phanirithvij <phanirithvij2000@gmail.com>
---
 pkgs/by-name/sw/swaptop/package.nix | 37 +++++++++++++++++++++++++++++
 1 file changed, 37 insertions(+)
 create mode 100644 pkgs/by-name/sw/swaptop/package.nix

diff --git a/pkgs/by-name/sw/swaptop/package.nix b/pkgs/by-name/sw/swaptop/package.nix
new file mode 100644
index 000000000000..e8d5fad80676
--- /dev/null
+++ b/pkgs/by-name/sw/swaptop/package.nix
@@ -0,0 +1,37 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  nix-update-script,
+}:
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "swaptop";
+  version = "1.0.6";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "luis-ota";
+    repo = "swaptop";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-qDAcGJWJYXC1dJIHanmYc1mAFCQ2UgzlnWm2qVjpxog=";
+  };
+
+  cargoHash = "sha256-MZg04YIFiFuYd3vsVeBD8n4jo+mBogZKCNV+dCPAxd8=";
+
+  # has no cli commands like --help --version
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    changelog = "https://github.com/luis-ota/swaptop/releases/tag/${finalAttrs.src.tag}";
+    description = "Swap usage monitor written in rust";
+    homepage = "https://github.com/luis-ota/swaptop";
+    license = lib.licenses.mit;
+    mainProgram = "swaptop";
+    maintainers = with lib.maintainers; [
+      phanirithvij
+    ];
+    platforms = lib.platforms.linux;
+  };
+})
