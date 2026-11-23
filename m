From: "Nidhish Chauhan" <solemnsquire@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] midicomp: init at 0.2.0
Date: Mon, 23 Nov 2026 16:34:52 +0000
Message-ID: <592184.patch.6d128fef8177@nixpkgs.nixlore.dev>
In-Reply-To: <592184@nixpkgs.nixlore.dev>
References: <592184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592184/commits/6d128fef81778b969b1ce974187c93e22da565f3
X-GitHub-Login: yet-another-npc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mi/midicomp/package.nix | 42 ++++++++++++++++++++++++++++
 1 file changed, 42 insertions(+)
 create mode 100644 pkgs/by-name/mi/midicomp/package.nix

diff --git a/pkgs/by-name/mi/midicomp/package.nix b/pkgs/by-name/mi/midicomp/package.nix
new file mode 100644
index 000000000000..e314599eea1b
--- /dev/null
+++ b/pkgs/by-name/mi/midicomp/package.nix
@@ -0,0 +1,42 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  versionCheckHook,
+  nix-update-script,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "midicomp";
+  version = "0.2.0";
+
+  src = fetchFromGitHub {
+    owner = "markc";
+    repo = "midicomp";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-Qhv66H03SS4dHQ+uAYjAZ4pUItWYuTfSK8LLjcaXvsk=";
+  };
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  nativeBuildInputs = [ cmake ];
+
+  doCheck = true;
+
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Convert SMF MIDI files to and from plain text";
+    homepage = "https://github.com/markc/midicomp";
+    changelog = "https://github.com/markc/midicomp/releases/tag/${finalAttrs.src.tag}";
+    mainProgram = "midicomp";
+    platforms = lib.platforms.unix;
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ castorNova2 ];
+  };
+})
