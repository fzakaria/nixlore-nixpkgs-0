From: "chillcicada" <2210227279@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gittype: init at 0.10.0
Date: Mon, 08 Dec 2025 06:59:28 +0000
Message-ID: <468893.patch.7537cb81ea0f@nixpkgs.nixlore.dev>
In-Reply-To: <468893@nixpkgs.nixlore.dev>
References: <468893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468893/commits/7537cb81ea0f0e3a6c29e57604574810141bfb6f
X-GitHub-Login: chillcicada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gi/gittype/package.nix | 72 +++++++++++++++++++++++++++++
 1 file changed, 72 insertions(+)
 create mode 100644 pkgs/by-name/gi/gittype/package.nix

diff --git a/pkgs/by-name/gi/gittype/package.nix b/pkgs/by-name/gi/gittype/package.nix
new file mode 100644
index 000000000000..1f1368c1df29
--- /dev/null
+++ b/pkgs/by-name/gi/gittype/package.nix
@@ -0,0 +1,72 @@
+{
+  lib,
+  rustPlatform,
+  stdenvNoCC,
+  fetchFromGitHub,
+  pkg-config,
+  openssl,
+  libgit2,
+  libssh2,
+  gitMinimal,
+  versionCheckHook,
+  nix-update-script,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "gittype";
+  version = "0.10.0";
+
+  src = fetchFromGitHub {
+    owner = "unhappychoice";
+    repo = "gittype";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-pzJWXVCGUn85OCHMRlMY5ufrGyJyuhhkYLUk4e01Ri0=";
+  };
+
+  cargoHash = "sha256-E1LKaiTClHmrF7zhGEj1rfELKryIiyVKIf/8Rozm1RQ=";
+
+  nativeBuildInputs = [ pkg-config ];
+
+  buildInputs = [
+    openssl
+    libgit2
+    libssh2
+  ];
+
+  env = {
+    OPENSSL_NO_VENDOR = 1;
+    LIBGIT2_NO_VENDOR = 1;
+    LIBSSH2_SYS_USE_PKG_CONFIG = 1;
+  };
+
+  nativeCheckInputs = [ gitMinimal ];
+
+  checkFlags = [
+    "--skip=unit::domain::services::challenge_generator::challenge_generator_tests::"
+  ]
+  ++ lib.optionals stdenvNoCC.hostPlatform.isDarwin [
+    "--skip=unit::domain::services::scoring::tracker::stage::test_pause_resume"
+    "--skip=unit::domain::services::scoring::calculator::stage::test_calculate_with_pauses"
+    "--skip=unit::domain::services::scoring::calculator::stage::test_pause_resume"
+  ];
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  versionCheckProgramArg = "--version";
+  doInstallCheck = true;
+
+  __structuredAttrs = true;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "CLI code-typing game that turns your source code into typing challenges";
+    homepage = "https://github.com/unhappychoice/gittype";
+    changelog = "https://github.com/unhappychoice/gittype/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ chillcicada ];
+    mainProgram = "gittype";
+    # corrupted size vs. prev_size
+    # error: test failed, to rerun pass `--test mod`
+    broken = stdenvNoCC.hostPlatform.isAarch64 && stdenvNoCC.hostPlatform.isLinux;
+  };
+})
