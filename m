From: "RizRiyz" <2667489+RizRiyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] luvus: init at 0.11.0
Date: Tue, 28 Jul 2026 04:10:15 +0000
Message-ID: <546545.patch.65696d4244cb@nixpkgs.nixlore.dev>
In-Reply-To: <546545@nixpkgs.nixlore.dev>
References: <546545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546545/commits/65696d4244cb3f9a151a4ceb760846eab87ee201
X-GitHub-Login: RizRiyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Anish Pallati <ripe.jet6476@anish.email>

Co-authored-by: Ross George <mrrosspgeorge@gmail.com>

Assisted-by: Claude Code (Claude Opus 4.8)

Assisted-by: OpenAI Codex (GPT-5.6-sol)
---
 pkgs/by-name/lu/luvus/package.nix | 65 +++++++++++++++++++++++++++++++
 1 file changed, 65 insertions(+)
 create mode 100644 pkgs/by-name/lu/luvus/package.nix

diff --git a/pkgs/by-name/lu/luvus/package.nix b/pkgs/by-name/lu/luvus/package.nix
new file mode 100644
index 000000000000..d8f6d8d7349d
--- /dev/null
+++ b/pkgs/by-name/lu/luvus/package.nix
@@ -0,0 +1,65 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  makeWrapper,
+  versionCheckHook,
+  git,
+  gh,
+  openssh,
+  bashInteractive,
+  coreutils,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "luvus";
+  version = "0.11.0";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "RizRiyz";
+    repo = "luvus";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-aKL/5N0E91IVIG7drMwKozNQy/bzy/78VdNCl67Dunc=";
+  };
+
+  cargoHash = "sha256-CqRDKuHC5kwIdGXLdpehBRoV1kE+Vj2Mj7xix3anz9k=";
+
+  nativeBuildInputs = [ makeWrapper ];
+
+  # The test suite spawns real PTYs, `ps`, and child processes and reads $HOME,
+  # all awkward inside the Nix sandbox; upstream CI runs the full suite on every
+  # push, so the package build just compiles the release binary.
+  doCheck = false;
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+
+  postFixup = ''
+    wrapProgram $out/bin/luvus \
+      --suffix PATH : ${
+        lib.makeBinPath [
+          git
+          gh
+          openssh
+        ]
+      } \
+      --prefix PATH : ${
+        lib.makeBinPath [
+          bashInteractive
+          coreutils
+        ]
+      }
+  '';
+
+  meta = {
+    description = "Mission control for your AI coding agents";
+    homepage = "https://luvus.dev";
+    changelog = "https://github.com/RizRiyz/luvus/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.agpl3Plus;
+    mainProgram = "luvus";
+    maintainers = with lib.maintainers; [ rizriyz ];
+    platforms = lib.platforms.unix;
+  };
+})
