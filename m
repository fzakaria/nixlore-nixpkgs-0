From: "Vo Van Nghia" <git@vnghia.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] captive-browser: allow use custom chromium package
Date: Fri, 13 Nov 2026 17:10:11 +0000
Message-ID: <587765.patch.4826fb5e1e6d@nixpkgs.nixlore.dev>
In-Reply-To: <587765@nixpkgs.nixlore.dev>
References: <587765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587765/commits/4826fb5e1e6df3e49479156eb72037b924416c64
X-GitHub-Login: vnghia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/programs/captive-browser.nix | 17 ++++++++++++-----
 1 file changed, 12 insertions(+), 5 deletions(-)

diff --git a/nixos/modules/programs/captive-browser.nix b/nixos/modules/programs/captive-browser.nix
index 95c5c37e92be..c87e072b2c33 100644
--- a/nixos/modules/programs/captive-browser.nix
+++ b/nixos/modules/programs/captive-browser.nix
@@ -25,7 +25,7 @@ let
     chromium:
     concatStringsSep " " [
       ''env XDG_CONFIG_HOME="$PREV_CONFIG_HOME"''
-      "${chromium}/bin/chromium"
+      "${lib.getExe chromium}"
       "--user-data-dir=\${XDG_DATA_HOME:-$HOME/.local/share}/chromium-captive"
       ''--proxy-server="socks5://$PROXY"''
       ''--proxy-bypass-list="<-loopback>"''
@@ -56,7 +56,7 @@ let
   captive-browser-configured = pkgs.writeShellScriptBin "captive-browser" ''
     export PREV_CONFIG_HOME="$XDG_CONFIG_HOME"
     export XDG_CONFIG_HOME=${pkgs.writeTextDir "captive-browser.toml" ''
-      browser = """${cfg.browser}"""
+      browser = """${if cfg.browser != null then cfg.browser else (browserDefault cfg.browser-package)}"""
       dhcp-dns = """${cfg.dhcp-dns}"""
       socks5-addr = """${cfg.socks5-addr}"""
       ${optionalString cfg.bindInterface ''
@@ -81,10 +81,17 @@ in
       };
 
       # the options below are the same as in "captive-browser.toml"
+      browser-package = mkOption {
+        type = types.package;
+        default = pkgs.chromium;
+        description = ''
+          The chromium package to use with captive-browser
+        '';
+      };
+
       browser = mkOption {
-        type = types.str;
-        default = browserDefault pkgs.chromium;
-        defaultText = literalExpression (browserDefault "\${pkgs.chromium}");
+        type = types.nullOr types.str;
+        default = null;
         description = ''
           The shell (/bin/sh) command executed once the proxy starts.
           When browser exits, the proxy exits. An extra env var PROXY is available.
