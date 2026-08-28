From: "r-vdp" <ramses@well-founded.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/tests/tor: replace activation script with ExecStartPre
Date: Fri, 28 Aug 2026 09:39:19 +0000
Message-ID: <557328.patch.3f767a97dcde@nixpkgs.nixlore.dev>
In-Reply-To: <557328@nixpkgs.nixlore.dev>
References: <557328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557328/commits/3f767a97dcde6aab31535840deb6a04f38239be1
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Part of #475305.
---
 nixos/tests/tor.nix | 19 +++++++++++--------
 1 file changed, 11 insertions(+), 8 deletions(-)

diff --git a/nixos/tests/tor.nix b/nixos/tests/tor.nix
index fdd220e6daf6..401df0cf8921 100644
--- a/nixos/tests/tor.nix
+++ b/nixos/tests/tor.nix
@@ -160,14 +160,17 @@ let
 
     # Deploy pre-generated relay and authority keys before Tor starts.
     # This ensures the relay fingerprint matches what's in DirAuthority lines.
-    system.activationScripts.tor-keys = lib.stringAfter [ "users" "groups" ] ''
-      mkdir -p /var/lib/tor/keys
-      cp ${daKeysets.${name}}/keys/* /var/lib/tor/keys/
-      touch /var/lib/tor/sr-state
-      chown -R tor:tor /var/lib/tor
-      chmod 700 /var/lib/tor /var/lib/tor/keys
-      chmod 600 /var/lib/tor/keys/*
-    '';
+    # Runs as root (`+` prefix) so it can chown to tor:tor.
+    systemd.services.tor.serviceConfig.ExecStartPre = lib.mkBefore [
+      "+${pkgs.writeShellScript "tor-keys-${name}" ''
+        mkdir -p /var/lib/tor/keys
+        cp ${daKeysets.${name}}/keys/* /var/lib/tor/keys/
+        touch /var/lib/tor/sr-state
+        chown -R tor:tor /var/lib/tor
+        chmod 700 /var/lib/tor /var/lib/tor/keys
+        chmod 600 /var/lib/tor/keys/*
+      ''}"
+    ];
 
     services.tor = {
       enable = true;
