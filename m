From: "Peter H. Hoeg" <peter@hoeg.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/captive-browser: attrs -> toml
Date: Mon, 06 Jul 2026 15:48:09 +0000
Message-ID: <538992.patch.58ecaa6fcf6c@nixpkgs.nixlore.dev>
In-Reply-To: <538992@nixpkgs.nixlore.dev>
References: <538992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538992/commits/58ecaa6fcf6c73c7a9ab234c077d708beeb92caa
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Instead of inlining thing, use a proper toml writer.
---
 nixos/modules/programs/captive-browser.nix | 25 +++++++++++++++-------
 1 file changed, 17 insertions(+), 8 deletions(-)

diff --git a/nixos/modules/programs/captive-browser.nix b/nixos/modules/programs/captive-browser.nix
index 95c5c37e92be..b2dac8babf59 100644
--- a/nixos/modules/programs/captive-browser.nix
+++ b/nixos/modules/programs/captive-browser.nix
@@ -11,6 +11,7 @@ let
   inherit (lib)
     concatStringsSep
     escapeShellArgs
+    optionalAttrs
     optionalString
     literalExpression
     mkEnableOption
@@ -45,6 +46,21 @@ let
       "http://cache.nixos.org/"
     ];
 
+  cfgDrv =
+    let
+      attrs = {
+        inherit (cfg) browser dhcp-dns socks5-addr;
+      }
+      // optionalAttrs cfg.bindInterface {
+        bind-device = cfg.interface;
+      };
+      file = (pkgs.formats.toml { }).generate "captive-browser.toml" attrs;
+
+    in
+    pkgs.runCommandLocal "captive-browser" { } ''
+      install -Dm444 ${file} $out/${file.name}
+    '';
+
   desktopItem = pkgs.makeDesktopItem {
     name = "captive-browser";
     desktopName = "Captive Portal Browser";
@@ -55,14 +71,7 @@ let
 
   captive-browser-configured = pkgs.writeShellScriptBin "captive-browser" ''
     export PREV_CONFIG_HOME="$XDG_CONFIG_HOME"
-    export XDG_CONFIG_HOME=${pkgs.writeTextDir "captive-browser.toml" ''
-      browser = """${cfg.browser}"""
-      dhcp-dns = """${cfg.dhcp-dns}"""
-      socks5-addr = """${cfg.socks5-addr}"""
-      ${optionalString cfg.bindInterface ''
-        bind-device = """${cfg.interface}"""
-      ''}
-    ''}
+    export XDG_CONFIG_HOME=${cfgDrv}
     exec ${cfg.package}/bin/captive-browser
   '';
 in
