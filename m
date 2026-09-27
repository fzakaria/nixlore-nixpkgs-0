From: "Steven Smith" <geekiac@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nix-interactive: init at 0.1.0
Date: Sun, 27 Sep 2026 14:27:16 +0000
Message-ID: <567518.patch.8c58a1b06505@nixpkgs.nixlore.dev>
In-Reply-To: <567518@nixpkgs.nixlore.dev>
References: <567518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567518/commits/8c58a1b065051b5c6b7447148cfc8771de8d42e0
X-GitHub-Login: Geekiac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Interactive historical diff viewer for Nix generations: browse NixOS and
home-manager generations, see package-level diffs between any two (nvd
compatible), why packages are present, and which config commits made
each change. Homepage: https://github.com/Geekiac/nix-interactive

Assisted-by: Claude Code (Claude Opus 5.5, claude-opus-5-5)
---
 pkgs/by-name/ni/nix-interactive/package.nix | 52 +++++++++++++++++++++
 1 file changed, 52 insertions(+)
 create mode 100644 pkgs/by-name/ni/nix-interactive/package.nix

diff --git a/pkgs/by-name/ni/nix-interactive/package.nix b/pkgs/by-name/ni/nix-interactive/package.nix
new file mode 100644
index 000000000000..b85ca6397735
--- /dev/null
+++ b/pkgs/by-name/ni/nix-interactive/package.nix
@@ -0,0 +1,52 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  makeWrapper,
+  nvd,
+  git,
+  versionCheckHook,
+  nix-update-script,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "nix-interactive";
+  version = "0.1.0";
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "Geekiac";
+    repo = "nix-interactive";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-HUa+A06FF5xY/I5KV1nJ41MjFksF9XWgeqtVH0huTlo=";
+  };
+
+  cargoHash = "sha256-F+eQngeaOdl2/ND+/0UaKMMGg2alfR7BzSDnuEtN+5w=";
+
+  nativeBuildInputs = [ makeWrapper ];
+
+  # nvd and git back the viewer's nvd and commit views. `nix` itself is left to the
+  # user's PATH so it matches their daemon.
+  postInstall = ''
+    wrapProgram $out/bin/nixi --suffix PATH : ${
+      lib.makeBinPath [
+        nvd
+        git
+      ]
+    }
+  '';
+
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Interactive historical diff viewer for Nix generations";
+    homepage = "https://github.com/Geekiac/nix-interactive";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ geekiac ];
+    mainProgram = "nixi";
+    platforms = lib.platforms.unix;
+  };
+})
