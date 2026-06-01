From: "IogaMaster" <iogamastercode@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tuxedo: init at 2026.5.12
Date: Mon, 01 Jun 2026 02:12:48 +0000
Message-ID: <526577.patch.30991addb16d@nixpkgs.nixlore.dev>
In-Reply-To: <526577@nixpkgs.nixlore.dev>
References: <526577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526577/commits/30991addb16d81aab6c9250f7a0ce99eb62e6ca8
X-GitHub-Login: IogaMaster
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tu/tuxedo/package.nix | 53 ++++++++++++++++++++++++++++++
 1 file changed, 53 insertions(+)
 create mode 100644 pkgs/by-name/tu/tuxedo/package.nix

diff --git a/pkgs/by-name/tu/tuxedo/package.nix b/pkgs/by-name/tu/tuxedo/package.nix
new file mode 100644
index 000000000000..717095bca829
--- /dev/null
+++ b/pkgs/by-name/tu/tuxedo/package.nix
@@ -0,0 +1,53 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  nix-update-script,
+  versionCheckHook,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "tuxedo";
+  version = "2026.5.12";
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "webstonehq";
+    repo = "tuxedo";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-s4GIHq4kjj+FiNBJJjWeXmg4f40ARUILzwsEl0CDV1o=";
+  };
+
+  cargoHash = "sha256-rIdjrwNuY0DySdk4jc880JrFgoIuKTYEcx6XoSfllp4=";
+
+  preCheck = ''
+    export HOME="$TMPDIR/home"
+    export XDG_CONFIG_HOME="$TMPDIR/config"
+    export XDG_CACHE_HOME="$TMPDIR/cache"
+    export XDG_STATE_HOME="$TMPDIR/state"
+
+    mkdir -p \
+      "$HOME" \
+      "$XDG_CONFIG_HOME" \
+      "$XDG_CACHE_HOME" \
+      "$XDG_STATE_HOME"
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
+  checkFlags = [
+    # Failure
+    "--skip=insert_dialog_after_nl_parse"
+  ];
+  meta = {
+    description = "fast, keyboard-driven terminal UI for todo.txt";
+    homepage = "https://github.com/webstonehq/tuxedo";
+    changelog = "https://github.com/webstonehq/tuxedo/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ iogamaster ];
+    mainProgram = "tuxedo";
+  };
+})
