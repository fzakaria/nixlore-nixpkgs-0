From: "Dilip" <igoldlip@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tgv: init at 0.1.0
Date: Thu, 23 Oct 2025 14:26:57 +0000
Message-ID: <454925.patch.db1f2287c61e@nixpkgs.nixlore.dev>
In-Reply-To: <454925@nixpkgs.nixlore.dev>
References: <454925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454925/commits/db1f2287c61e4f82b461893aac3be5690e23fcd2
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Dilip <igoldlip@gmail.com>
Co-authored-by: Mikael Voss <mvs@nyantec.com>
---
 pkgs/by-name/tg/tgv/package.nix | 61 +++++++++++++++++++++++++++++++++
 1 file changed, 61 insertions(+)
 create mode 100644 pkgs/by-name/tg/tgv/package.nix

diff --git a/pkgs/by-name/tg/tgv/package.nix b/pkgs/by-name/tg/tgv/package.nix
new file mode 100644
index 000000000000..c49e45efac43
--- /dev/null
+++ b/pkgs/by-name/tg/tgv/package.nix
@@ -0,0 +1,61 @@
+{
+  lib,
+  fetchFromGitHub,
+  rustPlatform,
+  pkg-config,
+  perl,
+  openssl,
+  versionCheckHook,
+  nix-update-script,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "tgv";
+  version = "0.1.0";
+
+  src = fetchFromGitHub {
+    owner = "zeqianli";
+    repo = "tgv";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-i+ODCIpR7RpcC4y7c9hbH/mBilvZZRhu9/hJwUcdoNI=";
+  };
+
+  cargoHash = "sha256-+VggRnjIq+nB91pB5LEbPAsSigXJEV3IcBEQQnWjKRI=";
+
+  nativeBuildInputs = [
+    rustPlatform.bindgenHook
+    pkg-config
+    perl
+  ];
+
+  buildInputs = [
+    openssl
+  ];
+
+  nativeCheckInputs = [
+    versionCheckHook
+  ];
+
+  checkFlags = [
+    # requires network access
+    "--skip=tests::download_integration_test"
+    "--skip=tests::integration_test::case_1"
+    "--skip=tests::integration_test::case_2"
+    "--skip=tests::integration_test::case_3"
+  ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Terminal genome explorer";
+    homepage = "https://github.com/zeqianli/tgv";
+    changelog = "https://github.com/zeqianli/tgv/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [
+      idlip
+      mvs
+    ];
+
+    mainProgram = "tgv";
+  };
+})
