From: "223740" <code@223740.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] uniffi-bindgen: init at 0.32.2
Date: Tue, 27 Oct 2026 14:39:45 +0000
Message-ID: <579677.patch.1bf4f8675b4a@nixpkgs.nixlore.dev>
In-Reply-To: <579677@nixpkgs.nixlore.dev>
References: <579677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579677/commits/1bf4f8675b4ad1aa0bbe30f49c2ada86f9fa88ed
X-GitHub-Login: 223740
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Fable 5.1)
---
 pkgs/by-name/un/uniffi-bindgen/package.nix | 42 ++++++++++++++++++++++
 1 file changed, 42 insertions(+)
 create mode 100644 pkgs/by-name/un/uniffi-bindgen/package.nix

diff --git a/pkgs/by-name/un/uniffi-bindgen/package.nix b/pkgs/by-name/un/uniffi-bindgen/package.nix
new file mode 100644
index 000000000000..fc814d2693dd
--- /dev/null
+++ b/pkgs/by-name/un/uniffi-bindgen/package.nix
@@ -0,0 +1,42 @@
+{
+  lib,
+  rustPlatform,
+  fetchCrate,
+  versionCheckHook,
+  nix-update-script,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "uniffi-bindgen";
+  version = "0.32.2";
+  __structuredAttrs = true;
+
+  src = fetchCrate {
+    pname = "uniffi";
+    inherit (finalAttrs) version;
+    hash = "sha256-uqjfflRbwGPJmgpc7+3K6zJbzFsLRpOvEwPXKHMJSR8=";
+  };
+
+  cargoHash = "sha256-Rk1SuDY3Oyu6Hp1Bo1ftGg10CakHXUMolVOSJ3VVfrA=";
+
+  buildFeatures = [ "cli" ];
+
+  # The only tests are a trybuild UI test, whose pinned rustc diagnostics don't
+  # match nixpkgs' rustc, and an integration test that hardcodes the upstream
+  # monorepo's source path, which the published crate doesn't have.
+  doCheck = false;
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Multi-language bindings generator for Rust";
+    homepage = "https://mozilla.github.io/uniffi-rs";
+    changelog = "https://github.com/mozilla/uniffi-rs/blob/v${finalAttrs.version}/CHANGELOG.md";
+    license = lib.licenses.mpl20;
+    maintainers = with lib.maintainers; [ _223740 ];
+    mainProgram = "uniffi-bindgen";
+  };
+})
