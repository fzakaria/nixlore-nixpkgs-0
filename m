From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] graudit: init at 4.1
Date: Sun, 15 Nov 2026 11:27:26 +0000
Message-ID: <588554.patch.c45b83defa45@nixpkgs.nixlore.dev>
In-Reply-To: <588554@nixpkgs.nixlore.dev>
References: <588554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588554/commits/c45b83defa4544fa172d4b8701fa437c57614355
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Source code auditing tool

https://github.com/wireghoul/graudit
---
 pkgs/by-name/gr/graudit/package.nix | 93 +++++++++++++++++++++++++++++
 1 file changed, 93 insertions(+)
 create mode 100644 pkgs/by-name/gr/graudit/package.nix

diff --git a/pkgs/by-name/gr/graudit/package.nix b/pkgs/by-name/gr/graudit/package.nix
new file mode 100644
index 000000000000..e2857e43a3ed
--- /dev/null
+++ b/pkgs/by-name/gr/graudit/package.nix
@@ -0,0 +1,93 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  coreutils,
+  gnugrep,
+  groff,
+  makeWrapper,
+  nix-update-script,
+  versionCheckHook,
+  which,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "graudit";
+  version = "4.1";
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  src = fetchFromGitHub {
+    owner = "wireghoul";
+    repo = "graudit";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-PHsXrMWTsAbsvIKpxTlGKrmDcLy/qyEtbTy49NF5I7c=";
+  };
+
+  postPatch = ''
+    substituteInPlace graudit \
+      --replace-fail '#!/bin/bash' '#!${stdenv.shell}'
+  '';
+
+  nativeBuildInputs = [
+    groff
+    makeWrapper
+  ];
+
+  buildInputs = [
+    coreutils
+    gnugrep
+    which
+  ];
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
+  buildPhase = ''
+    runHook preBuild
+    make signatures manpages
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    install -Dm755 graudit $out/libexec/graudit/graudit
+    install -dm755 $out/libexec/graudit/signatures
+    install -m644 -t $out/libexec/graudit/signatures signatures/*.db
+    install -dm755 $out/libexec/graudit/misc
+    install -m644 -t $out/libexec/graudit/misc misc/*.db
+
+    makeWrapper $out/libexec/graudit/graudit $out/bin/graudit \
+      --prefix PATH : ${
+        lib.makeBinPath [
+          coreutils
+          gnugrep
+          which
+        ]
+      }
+
+    runHook postInstall
+  '';
+
+  postInstall = ''
+    install -Dm644 graudit.1 $out/share/man/man1/graudit.1
+    install -Dm644 graudit.7 $out/share/man/man7/graudit.7
+  '';
+
+  doInstallCheck = true;
+
+  versionCheckProgramArg = "-v";
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Source code auditing tool";
+    homepage = "https://github.com/wireghoul/graudit";
+    changelog = "https://github.com/wireghoul/graudit/blob/${finalAttrs.src.rev}/Changelog";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ fab ];
+    mainProgram = "graudit";
+    platforms = lib.platforms.all;
+  };
+})
