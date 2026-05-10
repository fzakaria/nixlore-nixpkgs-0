From: "Ra77a3l3-jar" <raffaelemeo77@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] replaySh: init at 0.2.2
Date: Sun, 10 May 2026 16:12:38 +0000
Message-ID: <518743.patch.d6bc8cc671cb@nixpkgs.nixlore.dev>
In-Reply-To: <518743@nixpkgs.nixlore.dev>
References: <518743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518743/commits/d6bc8cc671cbe6c6e1ee6506d47ef13abcf26a0d
X-GitHub-Login: Ra77a3l3-jar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/replaySh/package.nix | 46 ++++++++++++++++++++++++++++
 pkgs/by-name/re/replaySh/update.sh   |  6 ++++
 2 files changed, 52 insertions(+)
 create mode 100644 pkgs/by-name/re/replaySh/package.nix
 create mode 100755 pkgs/by-name/re/replaySh/update.sh

diff --git a/pkgs/by-name/re/replaySh/package.nix b/pkgs/by-name/re/replaySh/package.nix
new file mode 100644
index 000000000000..9c79815cd27e
--- /dev/null
+++ b/pkgs/by-name/re/replaySh/package.nix
@@ -0,0 +1,46 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  installShellFiles,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "replaySh";
+  version = "0.2.2";
+
+  src = fetchFromGitHub {
+    owner = "Ra77a3l3-jar";
+    repo = "replaySh";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-nSOS6lCOCnsS0drD2GOBcm3r5OAhv/bE6gjhQA5zBIo=";
+  };
+
+  cargoHash = "sha256-aMaXnDNHHBtmbm9jFCM24sBzRA4z6DNLd1vJZBOYaSw=";
+
+  __structuredAttrs = true;
+
+  nativeBuildInputs = [ installShellFiles ];
+
+  doCheck = true;
+
+  postInstall = ''
+    export HOME=$(mktemp -d)
+    $out/bin/replay completions --install bash
+    $out/bin/replay completions --install fish
+    $out/bin/replay completions --install zsh
+    installShellCompletion --bash "$HOME/.local/share/bash-completion/completions/replay"
+    installShellCompletion --fish "$HOME/.config/fish/completions/replay.fish"
+    installShellCompletion --zsh "$HOME/.local/share/zsh/site-functions/_replay"
+  '';
+
+  passthru.updateScript = ./update.sh;
+
+  meta = {
+    description = "Record once, replay forever — a CLI workflow recorder and replayer";
+    homepage = "https://github.com/Ra77a3l3-jar/replaySh";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ Ra77a3l3-jar ];
+    mainProgram = "replay";
+  };
+})
diff --git a/pkgs/by-name/re/replaySh/update.sh b/pkgs/by-name/re/replaySh/update.sh
new file mode 100755
index 000000000000..f3c44a672bfd
--- /dev/null
+++ b/pkgs/by-name/re/replaySh/update.sh
@@ -0,0 +1,6 @@
+#!/usr/bin/env nix-shell
+#! nix-shell -I nixpkgs=./. -i bash -p nix-update
+
+set -euo pipefail
+
+nix-update replaySh
