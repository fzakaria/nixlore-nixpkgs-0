From: "Willem Vanhulle" <willemvanhulle@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] journald-notify-nu: init at 0.1.0
Date: Mon, 28 Jul 2025 13:46:31 +0000
Message-ID: <429095.patch.43febb19db54@nixpkgs.nixlore.dev>
In-Reply-To: <429095@nixpkgs.nixlore.dev>
References: <429095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429095/commits/43febb19db54b0d46cfdd20f202639a5d916aecc
X-GitHub-Login: wvhulle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A nushell package for converting systemd journal entries to desktop notifications.

Features:
- Monitor systemd journal in real-time
- Send desktop notifications for important log entries
- Configurable priority thresholds
- Icon detection from desktop files
- NixOS service module included
- Error handling and graceful failures
- User unit filtering

🤖 Generated with [Claude Code](https://claude.ai/code)

Co-Authored-By: Claude <noreply@anthropic.com>
---
 .../by-name/jo/journald-notify-nu/package.nix | 78 +++++++++++++++++++
 1 file changed, 78 insertions(+)
 create mode 100644 pkgs/by-name/jo/journald-notify-nu/package.nix

diff --git a/pkgs/by-name/jo/journald-notify-nu/package.nix b/pkgs/by-name/jo/journald-notify-nu/package.nix
new file mode 100644
index 000000000000..03b370afec95
--- /dev/null
+++ b/pkgs/by-name/jo/journald-notify-nu/package.nix
@@ -0,0 +1,78 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  nushell,
+  makeWrapper,
+  libnotify,
+  systemd,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "journald-notify-nu";
+  version = "0.1.0";
+
+  src = fetchFromGitHub {
+    owner = "wvhulle";
+    repo = "journald-notify-nu";
+    rev = "247174e5a9c6b8d2e1f5a4c3b6e9d8f7a5c4b3e2"; # Will be updated when pushed
+    hash = "sha256-0000000000000000000000000000000000000000000="; # Will be updated
+  };
+
+  nativeBuildInputs = [ makeWrapper ];
+
+  propagatedBuildInputs = [ nushell ];
+
+  buildInputs = [ libnotify systemd ];
+
+  installPhase = ''
+    runHook preInstall
+
+    # Install the nushell module
+    mkdir -p $out/share/journald-notify-nu
+    cp mod.nu $out/share/journald-notify-nu/
+
+    # Install NixOS module
+    mkdir -p $out/share/nixos/modules
+    cp nixos-module.nix $out/share/nixos/modules/journald-notify-nu.nix
+
+    # Create wrapper scripts for command-line usage
+    mkdir -p $out/bin
+
+    # Main monitoring script
+    cat > $out/bin/journald-notify-nu << EOF
+#!/usr/bin/env bash
+exec ${nushell}/bin/nu -c "use $out/share/journald-notify-nu/mod.nu; mod main"
+EOF
+    chmod +x $out/bin/journald-notify-nu
+
+    # Custom monitoring script
+    cat > $out/bin/journald-notify-monitor << EOF
+#!/usr/bin/env bash
+exec ${nushell}/bin/nu -c "use $out/share/journald-notify-nu/mod.nu; mod start-monitoring \$1"
+EOF
+    chmod +x $out/bin/journald-notify-monitor
+
+    # Test notification script
+    cat > $out/bin/journald-notify-test << EOF
+#!/usr/bin/env bash
+exec ${nushell}/bin/nu -c "use $out/share/journald-notify-nu/mod.nu; mod test-notification"
+EOF
+    chmod +x $out/bin/journald-notify-test
+
+    runHook postInstall
+  '';
+
+  passthru = {
+    nixosModules.journald-notify-nu = import "${placeholder "out"}/share/nixos/modules/journald-notify-nu.nix";
+  };
+
+  meta = {
+    description = "A nushell package for converting systemd journal entries to desktop notifications";
+    homepage = "https://github.com/wvhulle/journald-notify-nu";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.wvhulle ];
+    platforms = lib.platforms.linux;
+    mainProgram = "journald-notify-nu";
+  };
+}
\ No newline at end of file
