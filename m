From: "Defelo" <mail@defelo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] cornucopia: init at 1.0.0
Date: Wed, 03 Jun 2026 13:01:16 +0000
Message-ID: <527547.patch.a14cb6bda4a6@nixpkgs.nixlore.dev>
In-Reply-To: <527547@nixpkgs.nixlore.dev>
References: <527547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527547/commits/a14cb6bda4a6be20606847c44192d5a91a3b9151
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/cornucopia/package.nix | 48 ++++++++++++++++++++++++++
 1 file changed, 48 insertions(+)
 create mode 100644 pkgs/by-name/co/cornucopia/package.nix

diff --git a/pkgs/by-name/co/cornucopia/package.nix b/pkgs/by-name/co/cornucopia/package.nix
new file mode 100644
index 000000000000..93c77909ee39
--- /dev/null
+++ b/pkgs/by-name/co/cornucopia/package.nix
@@ -0,0 +1,48 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  versionCheckHook,
+  nix-update-script,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "cornucopia";
+  version = "1.0.0";
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "cornucopia-rs";
+    repo = "cornucopia";
+    tag = "cornucopia-v${finalAttrs.version}";
+    hash = "sha256-qlhdBI8XadU2dMbBEGRzWbZMdCkzt5u5ywfcvuIEYC8=";
+  };
+
+  cargoHash = "sha256-Tm951lRd53Mzw9UwpDHQ11KRhk0Mj/XaGXcKqSE43cM=";
+
+  cargoBuildFlags = [ "--package=cornucopia" ];
+
+  cargoTestFlags = finalAttrs.cargoBuildFlags;
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+
+  passthru.updateScript = nix-update-script {
+    extraArgs = [
+      "--version-regex"
+      "cornucopia-v(.*)"
+    ];
+  };
+
+  meta = {
+    description = "Generate type-checked Rust from your PostgreSQL";
+    homepage = "https://github.com/cornucopia-rs/cornucopia";
+    changelog = "https://github.com/cornucopia-rs/cornucopia/blob/cornucopia-v${finalAttrs.version}/CHANGELOG.md";
+    license = with lib.licenses; [
+      mit
+      asl20
+    ];
+    maintainers = with lib.maintainers; [ defelo ];
+    mainProgram = "cornucopia";
+  };
+})
