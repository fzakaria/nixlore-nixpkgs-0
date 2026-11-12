From: "Athan Clark" <athan.clark@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ltext: init at 0.2.2
Date: Thu, 12 Nov 2026 03:27:45 +0000
Message-ID: <587004.patch.82ddf5929e88@nixpkgs.nixlore.dev>
In-Reply-To: <587004@nixpkgs.nixlore.dev>
References: <587004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587004/commits/82ddf5929e888a188c806eaaf6c71455d69f4981
X-GitHub-Login: athanclark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
Co-Authored-By: Claude Opus 5.5 <noreply@anthropic.com>
Claude-Session: https://claude.ai/code/session_013U2GQm2bderRCKN13NENz8
---
 pkgs/by-name/lt/ltext/package.nix | 57 +++++++++++++++++++++++++++++++
 1 file changed, 57 insertions(+)
 create mode 100644 pkgs/by-name/lt/ltext/package.nix

diff --git a/pkgs/by-name/lt/ltext/package.nix b/pkgs/by-name/lt/ltext/package.nix
new file mode 100644
index 000000000000..a90d602d1902
--- /dev/null
+++ b/pkgs/by-name/lt/ltext/package.nix
@@ -0,0 +1,57 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  runCommand,
+  versionCheckHook,
+  nix-update-script,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "ltext";
+  version = "0.2.2";
+
+  src = fetchFromGitHub {
+    owner = "ltext";
+    repo = "ltext";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-BZHz/8oiv6eBMqwLlqf50gcTjsdDWX4q0ZORybryzrM=";
+  };
+
+  cargoHash = "sha256-kLoSzSgzK7QpRsYFfggmURmFxOLk7mf4UPryeIAwSNk=";
+
+  __structuredAttrs = true;
+
+  # Besides the unit and property tests, run the CLI golden test corpus.
+  postCheck = ''
+    patchShebangs golden/run.sh
+    golden/run.sh target/*/$cargoBuildType/ltext
+  '';
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+
+  passthru = {
+    updateScript = nix-update-script { };
+    # Render a template with the installed binary.
+    tests.render =
+      runCommand "ltext-test-render" { nativeBuildInputs = [ finalAttrs.finalPackage ]; }
+        ''
+          printf '{{ name }}\nHello,\n{{ name }}\n' > greeting
+          printf 'World\n' > name
+          ltext 'greeting name' > out
+          printf 'Hello,\nWorld\n' | diff - out
+          [ "$(ltext --type greeting)" = 'Text -> Text' ]
+          touch $out
+        '';
+  };
+
+  meta = {
+    description = "Text-file templating utility that treats files as higher-order functions";
+    homepage = "https://github.com/ltext/ltext";
+    changelog = "https://github.com/ltext/ltext/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [ athanclark ];
+    mainProgram = "ltext";
+  };
+})
