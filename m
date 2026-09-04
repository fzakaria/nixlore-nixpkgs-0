From: "Ben Siraphob" <bensiraphob@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xmpp-bridge: drop
Date: Fri, 04 Sep 2026 08:56:10 +0000
Message-ID: <559807.patch.1383b536c104@nixpkgs.nixlore.dev>
In-Reply-To: <559807@nixpkgs.nixlore.dev>
References: <559807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559807/commits/1383b536c1046fcbb6d3da8ffcc649558b17d575
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream archived it as unmaintained: https://github.com/majewsky/xmpp-bridge
---
 pkgs/by-name/xm/xmpp-bridge/package.nix | 51 -------------------------
 pkgs/top-level/aliases.nix              |  1 +
 2 files changed, 1 insertion(+), 51 deletions(-)
 delete mode 100644 pkgs/by-name/xm/xmpp-bridge/package.nix

diff --git a/pkgs/by-name/xm/xmpp-bridge/package.nix b/pkgs/by-name/xm/xmpp-bridge/package.nix
deleted file mode 100644
index 14dc4375de6c..000000000000
--- a/pkgs/by-name/xm/xmpp-bridge/package.nix
+++ /dev/null
@@ -1,51 +0,0 @@
-{
-  lib,
-  fetchFromGitHub,
-  stdenv,
-  pkg-config,
-  libstrophe,
-  installShellFiles,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "xmpp-bridge";
-  version = "0.6.0";
-
-  src = fetchFromGitHub {
-    owner = "majewsky";
-    repo = "xmpp-bridge";
-    rev = "v${finalAttrs.version}";
-    hash = "sha256-JXhVi2AiV/PmWPfoQJl/N92GAZQ9UxReAiCkiDxgdFY=";
-  };
-
-  nativeBuildInputs = [
-    installShellFiles
-    pkg-config
-  ];
-
-  buildInputs = [
-    libstrophe
-  ];
-
-  strictDeps = true;
-
-  # Makefile is hardcoded to install to /usr, install manually
-  installPhase = ''
-    runHook  preInstall
-
-    install -D -m 0755 build/xmpp-bridge "$out/bin/xmpp-bridge"
-    installManPage xmpp-bridge.1
-
-    runHook postInstall
-  '';
-
-  meta = {
-    description = "Connect command-line programs to XMPP";
-    homepage = "https://github.com/majewsky/xmpp-bridge";
-    license = lib.licenses.gpl3Plus;
-    mainProgram = "xmpp-bridge";
-    maintainers = with lib.maintainers; [ gigahawk ];
-    platforms = lib.platforms.unix;
-    broken = stdenv.hostPlatform.isDarwin;
-  };
-})
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 82cf65aa5c34..ad238af929ad 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -2763,6 +2763,7 @@ mapAliases {
   xmonad_log_applet = warnAlias "'xmonad_log_applet' has been renamed to 'xmonad-log-applet'" xmonad-log-applet; # Added 2026-07-27
   xmonad_log_applet_mate = warnAlias "'xmonad_log_applet_mate' has been renamed to 'xmonad-log-applet-mate'" xmonad-log-applet-mate; # Added 2026-07-27
   xmonad_log_applet_xfce = warnAlias "'xmonad_log_applet_xfce' has been renamed to 'xmonad-log-applet-xfce'" xmonad-log-applet-xfce; # Added 2026-07-27
+  xmpp-bridge = throw "'xmpp-bridge' has been removed as it is unmaintained upstream."; # Added 2026-09-04
   xneur = throw "'xneur' has been removed as it is unmaintained and depends on pcre, which is deprecated"; # Added 2026-06-06
   xo = throw "Use 'dbtpl' instead of 'xo'"; # Added 2025-09-28
   xonsh-unwrapped = throw "'xonsh-unwrapped' has been renamed to/replaced by 'python3Packages.xonsh'"; # Converted to throw 2025-10-27
