From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sandbox-runtime: init at 0.0.43
Date: Fri, 27 Mar 2026 15:53:15 +0000
Message-ID: <504139.patch.c4a974fdb9d4@nixpkgs.nixlore.dev>
In-Reply-To: <504139@nixpkgs.nixlore.dev>
References: <504139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504139/commits/c4a974fdb9d4bcfceb2e35ba9d89636a81ae628b
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sa/sandbox-runtime/package.nix | 72 +++++++++++++++++++++
 1 file changed, 72 insertions(+)
 create mode 100644 pkgs/by-name/sa/sandbox-runtime/package.nix

diff --git a/pkgs/by-name/sa/sandbox-runtime/package.nix b/pkgs/by-name/sa/sandbox-runtime/package.nix
new file mode 100644
index 000000000000..c3c69312fa17
--- /dev/null
+++ b/pkgs/by-name/sa/sandbox-runtime/package.nix
@@ -0,0 +1,72 @@
+{
+  lib,
+  stdenv,
+  buildNpmPackage,
+  fetchFromGitHub,
+
+  # runtime dependencies
+  ripgrep,
+  which,
+  # linux-only
+  bubblewrap,
+  socat,
+
+  versionCheckHook,
+  nix-update-script,
+}:
+
+buildNpmPackage (finalAttrs: {
+  pname = "sandbox-runtime";
+  version = "0.0.43";
+
+  src = fetchFromGitHub {
+    owner = "anthropic-experimental";
+    repo = "sandbox-runtime";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-DzsIWR4IreGkSUtaJ2v5kTrI2hbG9O2bozQkJYYZ8LM=";
+  };
+
+  postPatch =
+    # Fix the `--version` flag.
+    ''
+      substituteInPlace src/cli.ts \
+        --replace-fail "1.0.0" "${finalAttrs.version}"
+    '';
+
+  strictDeps = true;
+
+  npmDepsHash = "sha256-UUxkaGF1kUhq7XShxAq33oQoLG/aM5p/4rpXIH4I+yE=";
+
+  postFixup =
+    let
+      runtimeDeps = [
+        ripgrep
+        which
+      ]
+      ++ lib.optionals stdenv.hostPlatform.isLinux [
+        bubblewrap
+        socat
+      ];
+    in
+    ''
+      wrapProgram $out/bin/srt \
+        --prefix PATH ${lib.makeBinPath runtimeDeps}
+    '';
+
+  nativeInstallCheckInputs = [
+    versionCheckHook
+  ];
+  doInstallCheck = true;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Lightweight sandboxing tool for enforcing filesystem and network restrictions on arbitrary processes at the OS level, without requiring a container";
+    changelog = "https://github.com/anthropic-experimental/sandbox-runtime/releases/tag/${finalAttrs.src.tag}";
+    homepage = "https://github.com/anthropic-experimental/sandbox-runtime";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ GaetanLepage ];
+    mainProgram = "srt";
+    platforms = lib.platforms.linux ++ lib.platforms.darwin;
+  };
+})
