From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] uroman-rs: init at 0.7.0
Date: Thu, 07 Aug 2025 02:02:50 +0000
Message-ID: <431646.patch.634c4b28a120@nixpkgs.nixlore.dev>
In-Reply-To: <431646@nixpkgs.nixlore.dev>
References: <431646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431646/commits/634c4b28a120b708ef428a66222ec12ca4ece2cb
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ur/uroman-rs/package.nix | 36 +++++++++++++++++++++++++++
 1 file changed, 36 insertions(+)
 create mode 100644 pkgs/by-name/ur/uroman-rs/package.nix

diff --git a/pkgs/by-name/ur/uroman-rs/package.nix b/pkgs/by-name/ur/uroman-rs/package.nix
new file mode 100644
index 000000000000..d80a8c758a2c
--- /dev/null
+++ b/pkgs/by-name/ur/uroman-rs/package.nix
@@ -0,0 +1,36 @@
+{
+  lib,
+  rustPlatform,
+  fetchCrate,
+  versionCheckHook,
+  nix-update-script,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "uroman-rs";
+  version = "0.7.0";
+  __structuredAttrs = true;
+
+  src = fetchCrate {
+    inherit (finalAttrs) version;
+    crateName = "uroman";
+    hash = "sha256-9aQOi4fHUswPFZRB/K3sFjVbcllhZPMxRRLJFDL87ZI=";
+  };
+
+  cargoHash = "sha256-NCUOoU6oLW9SffoSd6UxwF3r3GWdw4N9t7/i5eb4Wgs=";
+
+  buildFeatures = [ "cli" ];
+
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Rust reimplementation of uroman, a universal romanizer";
+    homepage = "https://github.com/o24s/uroman-rs";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ yiyu ];
+    mainProgram = "uroman-rs";
+  };
+})
