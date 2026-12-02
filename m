From: "jaoleal" <jgleal@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] floresta-cli: init at 0.6.0
Date: Wed, 02 Dec 2026 10:36:02 +0000
Message-ID: <596547.patch.bbe8892fa0c5@nixpkgs.nixlore.dev>
In-Reply-To: <596547@nixpkgs.nixlore.dev>
References: <596547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596547/commits/bbe8892fa0c57e6c524cd49ed1ed6734c9fa7d73
X-GitHub-Login: jaoleal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/getfloresta/Floresta/releases/tag/v0.10.0

Assisted-by: Claude Code (Claude Opus 5, claude-opus-5[1m])
---
 pkgs/by-name/fl/floresta-cli/package.nix | 37 ++++++++++++++++++++++++
 1 file changed, 37 insertions(+)
 create mode 100644 pkgs/by-name/fl/floresta-cli/package.nix

diff --git a/pkgs/by-name/fl/floresta-cli/package.nix b/pkgs/by-name/fl/floresta-cli/package.nix
new file mode 100644
index 000000000000..02e8f25091c9
--- /dev/null
+++ b/pkgs/by-name/fl/floresta-cli/package.nix
@@ -0,0 +1,37 @@
+{
+  lib,
+  rustPlatform,
+  versionCheckHook,
+  florestad,
+}:
+
+rustPlatform.buildRustPackage {
+  pname = "floresta-cli";
+  # bin/floresta-cli/Cargo.toml is versioned independently of the Floresta
+  # release that florestad tracks.
+  version = "0.6.0";
+  inherit (florestad) src cargoDeps;
+  __structuredAttrs = true;
+
+  # bin/floresta-cli/src/main.rs asserts that floresta-rpc's `async` feature is
+  # off, and sharing a cargo invocation with florestad unifies features and
+  # turns it on, so this binary gets an invocation of its own.
+  cargoBuildFlags = [ "--package=floresta-cli" ];
+  cargoTestFlags = [ "--package=floresta-cli" ];
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+
+  meta = {
+    description = "Command-line client for the Floresta Bitcoin node";
+    homepage = "https://github.com/getfloresta/Floresta";
+    changelog = "https://github.com/getfloresta/Floresta/releases/tag/v${florestad.version}";
+    license = with lib.licenses; [
+      mit
+      asl20
+    ];
+    maintainers = with lib.maintainers; [ jaoleal ];
+    mainProgram = "floresta-cli";
+    platforms = lib.platforms.linux ++ lib.platforms.darwin;
+  };
+}
