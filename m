From: =?utf-8?q?Kristoffer_Plagborg_Bak_S=C3=B8rensen?= <kristoffer.plagborgbak.soerensen@beumer.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cargo-arc: init at 0.2.0
Date: Fri, 06 Mar 2026 17:08:41 +0000
Message-ID: <497273.patch.5426b41c3ac3@nixpkgs.nixlore.dev>
In-Reply-To: <497273@nixpkgs.nixlore.dev>
References: <497273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497273/commits/5426b41c3ac34006110f79a1d5bf2bb24907931e
X-GitHub-Login: kpbaks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/cargo-arc/package.nix | 45 +++++++++++++++++++++++++++
 1 file changed, 45 insertions(+)
 create mode 100644 pkgs/by-name/ca/cargo-arc/package.nix

diff --git a/pkgs/by-name/ca/cargo-arc/package.nix b/pkgs/by-name/ca/cargo-arc/package.nix
new file mode 100644
index 000000000000..405c971ae6f9
--- /dev/null
+++ b/pkgs/by-name/ca/cargo-arc/package.nix
@@ -0,0 +1,45 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  nix-update-script,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "cargo-arc";
+  version = "0.2.0";
+
+  src = fetchFromGitHub {
+    owner = "seflue";
+    repo = "cargo-arc";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-b6l9KIDM0V0DDXM5Q79w2ZAHg0nWnlphUdnJyzv3M4Q=";
+  };
+
+  cargoHash = "sha256-NNI1H96sMbGzxkXtvFIXxtPB6XNoPB2Ns4czmG+NGiE=";
+
+  checkFlags = [
+    # Tries to create temp dir
+    "--skip=test_analyze_not_git_repo"
+    # Tries to read from dir $CARGO_MANIFEST_DIR
+    "--skip=test_analyze_empty_history"
+    "--skip=test_analyze_real_repo"
+  ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Generate a collapsible arc diagram of your Cargo workspace as SVG";
+    homepage = "https://github.com/seflue/cargo-arc";
+    changelog = "https://github.com/seflue/cargo-arc/blob/${finalAttrs.src.rev}/CHANGELOG.md";
+    license = with lib.licenses; [
+      asl20
+      mit
+    ];
+    maintainers = with lib.maintainers; [
+      kpbaks
+      matthiasbeyer
+    ];
+    mainProgram = "cargo-arc";
+  };
+})
