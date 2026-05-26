From: "Carmine Paolino" <carmine@paolino.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] hyprmoncfg: init at 1.8.0
Date: Tue, 26 May 2026 14:59:51 +0000
Message-ID: <524473.patch.060236fbb043@nixpkgs.nixlore.dev>
In-Reply-To: <524473@nixpkgs.nixlore.dev>
References: <524473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524473/commits/060236fbb0432eaaaf1f4b589aa87511dd970ad6
X-GitHub-Login: crmne
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hy/hyprmoncfg/package.nix | 91 ++++++++++++++++++++++++++
 1 file changed, 91 insertions(+)
 create mode 100644 pkgs/by-name/hy/hyprmoncfg/package.nix

diff --git a/pkgs/by-name/hy/hyprmoncfg/package.nix b/pkgs/by-name/hy/hyprmoncfg/package.nix
new file mode 100644
index 000000000000..4d64d3739a57
--- /dev/null
+++ b/pkgs/by-name/hy/hyprmoncfg/package.nix
@@ -0,0 +1,91 @@
+{
+  lib,
+  bash,
+  buildGoModule,
+  fetchFromGitHub,
+  hyprland,
+  makeWrapper,
+  nix-update-script,
+  versionCheckHook,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "hyprmoncfg";
+  version = "1.8.0";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "crmne";
+    repo = "hyprmoncfg";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-hu3ekA4wAp83DE2v00B2n5gsZt2iSv0/OWbg5Mwo4gY=";
+  };
+
+  vendorHash = "sha256-gQbjvdKtO0hCXrs9RnWo1s0YeHf5W9t+8AgS2ELXlPo=";
+
+  env.CGO_ENABLED = 0;
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X github.com/crmne/hyprmoncfg/internal/buildinfo.Version=${finalAttrs.version}"
+    "-X github.com/crmne/hyprmoncfg/internal/buildinfo.Commit=0000000"
+    "-X github.com/crmne/hyprmoncfg/internal/buildinfo.Date=unknown"
+  ];
+
+  nativeBuildInputs = [ makeWrapper ];
+
+  nativeCheckInputs = [ hyprland ];
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
+  doCheck = true;
+
+  doInstallCheck = true;
+
+  postPatch = ''
+    substituteInPlace internal/daemon/daemon_test.go \
+      --replace-fail '#!/bin/bash' '#!${lib.getExe bash}'
+    substituteInPlace internal/apply/apply_test.go \
+      --replace-fail '#!/bin/bash' '#!${lib.getExe bash}' \
+      --replace-fail '#!/usr/bin/env bash' '#!${lib.getExe bash}' \
+      --replace-fail '#!/bin/sh' '#!${lib.getExe bash}'
+    substituteInPlace internal/hypr/client_test.go \
+      --replace-fail '#!/usr/bin/env bash' '#!${lib.getExe bash}'
+  '';
+
+  preCheck = ''
+    export TMPDIR=/tmp
+  '';
+
+  postInstall = ''
+    install -Dm644 packaging/applications/hyprmoncfg.desktop \
+      $out/share/applications/hyprmoncfg.desktop
+    install -Dm644 packaging/icons/hyprmoncfg.svg \
+      $out/share/icons/hicolor/scalable/apps/hyprmoncfg.svg
+    substituteInPlace packaging/systemd/hyprmoncfgd.service \
+      --replace-fail /usr/bin/hyprmoncfgd $out/bin/hyprmoncfgd
+    install -Dm644 packaging/systemd/hyprmoncfgd.service \
+      $out/share/systemd/user/hyprmoncfgd.service
+  '';
+
+  postFixup = ''
+    wrapProgram $out/bin/hyprmoncfg \
+      --prefix PATH : ${lib.makeBinPath [ hyprland ]}
+    wrapProgram $out/bin/hyprmoncfgd \
+      --prefix PATH : ${lib.makeBinPath [ hyprland ]}
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Terminal-first monitor configurator and auto-switching daemon for Hyprland";
+    homepage = "https://github.com/crmne/hyprmoncfg";
+    changelog = "https://github.com/crmne/hyprmoncfg/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ crmne ];
+    mainProgram = "hyprmoncfg";
+    platforms = hyprland.meta.platforms;
+  };
+})
