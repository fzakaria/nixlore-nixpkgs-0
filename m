From: "workflow" <4farlion@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] peon-ping: init at 1.8.1
Date: Sun, 15 Feb 2026 16:43:22 +0000
Message-ID: <490742.patch.89e3fb26c989@nixpkgs.nixlore.dev>
In-Reply-To: <490742@nixpkgs.nixlore.dev>
References: <490742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490742/commits/89e3fb26c98959b9fbcd42e0e2fc2ea35af25dde
X-GitHub-Login: workflow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pe/peon-ping/package.nix | 78 +++++++++++++++++++++++++++
 1 file changed, 78 insertions(+)
 create mode 100644 pkgs/by-name/pe/peon-ping/package.nix

diff --git a/pkgs/by-name/pe/peon-ping/package.nix b/pkgs/by-name/pe/peon-ping/package.nix
new file mode 100644
index 000000000000..f7abbd6cfad7
--- /dev/null
+++ b/pkgs/by-name/pe/peon-ping/package.nix
@@ -0,0 +1,78 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchFromGitHub,
+  bash,
+  makeWrapper,
+  installShellFiles,
+  python3,
+  curl,
+  coreutils,
+  libnotify,
+  nix-update-script,
+}:
+
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "peon-ping";
+  version = "1.8.1";
+
+  src = fetchFromGitHub {
+    owner = "PeonPing";
+    repo = "peon-ping";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-vndfP+fMS7FnDDQBS0UV6ZNg46Rno9E48DbYhoktYrw=";
+  };
+
+  nativeBuildInputs = [
+    makeWrapper
+    installShellFiles
+  ];
+
+  buildInputs = [ bash ];
+
+  dontBuild = true;
+
+  installPhase = ''
+    runHook preInstall
+
+    install -Dm755 peon.sh $out/lib/peon-ping/peon.sh
+    install -Dm644 config.json $out/lib/peon-ping/config.json
+
+    makeWrapper $out/lib/peon-ping/peon.sh $out/bin/peon \
+      --prefix PATH : ${
+        lib.makeBinPath [
+          coreutils
+          curl
+          libnotify
+          python3
+        ]
+      }
+
+    installShellCompletion --cmd peon \
+      --bash completions.bash \
+      --fish completions.fish
+
+    runHook postInstall
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Notification sound player for AI coding agents";
+    longDescription = ''
+      peon-ping plays game character voice lines when AI coding agents
+      (Claude Code, Cursor, Codex, etc.) need your attention. It supports
+      desktop and mobile notifications, multiple sound packs, and integrates
+      as hooks in IDE configurations.
+
+      Sound packs must be installed separately into
+      ~/.claude/hooks/peon-ping/packs/ — see the project README for details.
+    '';
+    homepage = "https://github.com/PeonPing/peon-ping";
+    changelog = "https://github.com/PeonPing/peon-ping/blob/v${finalAttrs.version}/CHANGELOG.md";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ workflow ];
+    platforms = lib.platforms.linux;
+    mainProgram = "peon";
+  };
+})
