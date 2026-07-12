From: "beeb" <703631+beeb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] amber-lsp: init at 0.3.0
Date: Sun, 12 Jul 2026 11:05:31 +0000
Message-ID: <541013.patch.f8cf3ec64d03@nixpkgs.nixlore.dev>
In-Reply-To: <541013@nixpkgs.nixlore.dev>
References: <541013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541013/commits/f8cf3ec64d037b976a8af7d23b508f0597a732f8
X-GitHub-Login: beeb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/am/amber-lsp/package.nix | 44 +++++++++++++++++++++++++++
 1 file changed, 44 insertions(+)
 create mode 100644 pkgs/by-name/am/amber-lsp/package.nix

diff --git a/pkgs/by-name/am/amber-lsp/package.nix b/pkgs/by-name/am/amber-lsp/package.nix
new file mode 100644
index 000000000000..e3fd263c7385
--- /dev/null
+++ b/pkgs/by-name/am/amber-lsp/package.nix
@@ -0,0 +1,44 @@
+{
+  fetchFromGitHub,
+  lib,
+  makeWrapper,
+  rustPlatform,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "amber-lsp";
+  version = "0.3.0";
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "amber-lang";
+    repo = "amber-lsp";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-d5FJGeQol6NPVCbZ8F97s6jiV/JrbVJMcXwro2hBJfI=";
+  };
+
+  strictDeps = true;
+  nativeBuildInputs = [ makeWrapper ];
+
+  cargoHash = "sha256-YSoNYjru/CWEYNqSkjCKFDps3XmmCRo4VaZ6n/7pI5A=";
+
+  # Each of the 380+ async tests spins up a tokio runtime which can exhaust
+  # memory if run in parallel on many cores.
+  checkFlags = [ "--test-threads=4" ];
+
+  postFixup = ''
+    # By default it wants to write to $out/amber-lsp-resources
+    wrapProgram $out/bin/amber-lsp \
+      --run '
+        export AMBER_LSP_RESOURCES_DIR="''${XDG_DATA_HOME:-$HOME/.local/share}/amber-lsp-resources"
+      '
+  '';
+
+  meta = {
+    description = "Amber's Language Server";
+    homepage = "https://github.com/amber-lang/amber-lsp";
+    license = lib.licenses.gpl3Only;
+    mainProgram = "amber-lsp";
+    maintainers = with lib.maintainers; [ beeb ];
+  };
+})
