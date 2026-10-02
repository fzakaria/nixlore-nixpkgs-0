From: "heki" <186204649+ferris-qq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/resolved: set networkmanager.dns with mkDefault
Date: Fri, 02 Oct 2026 19:41:41 +0000
Message-ID: <569556.patch.4a12c578b65c@nixpkgs.nixlore.dev>
In-Reply-To: <569556@nixpkgs.nixlore.dev>
References: <569556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569556/commits/4a12c578b65cb3e7ee954ebb68c50273ff3f81ef
X-GitHub-Login: ferris-qq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

resolved.nix sets `networking.networkmanager.dns` with a plain
definition, so a configuration that enables resolved and wants another
NetworkManager DNS mode, such as "none", has to use `lib.mkForce`: a
plain definition fails with "conflicting definition values". Use
`mkDefault`. The default stays "systemd-resolved".

Assisted-by: Claude Code (Claude Opus 5.5)
---
 nixos/modules/system/boot/resolved.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/system/boot/resolved.nix b/nixos/modules/system/boot/resolved.nix
index b6ee65c56676..623d2a94f621 100644
--- a/nixos/modules/system/boot/resolved.nix
+++ b/nixos/modules/system/boot/resolved.nix
@@ -15,6 +15,7 @@ let
     literalExpression
     mapAttrs'
     mapAttrsToList
+    mkDefault
     mkIf
     mkMerge
     mkOption
@@ -221,7 +222,7 @@ in
       ) cfg.dnsDelegates;
 
       # If networkmanager is enabled, ask it to interface with resolved.
-      networking.networkmanager.dns = "systemd-resolved";
+      networking.networkmanager.dns = mkDefault "systemd-resolved";
 
       # Since we explicitly provide a resolv.conf, disable resolvconf
       networking.resolvconf.enable = false;
