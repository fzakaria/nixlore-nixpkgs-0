From: "blenderfreaky" <blenderfreaky@mailbox.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] ivpn{,-service}: add nix-update-script
Date: Thu, 21 Aug 2025 03:25:34 +0000
Message-ID: <435468.patch.97f99edc67ce@nixpkgs.nixlore.dev>
In-Reply-To: <435468@nixpkgs.nixlore.dev>
References: <435468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435468/commits/97f99edc67cec3551665718fc01ec916abed4fa4
X-GitHub-Login: kilyanni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/ivpn/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/tools/networking/ivpn/default.nix b/pkgs/tools/networking/ivpn/default.nix
index c90c674d6dca..9f80772266b0 100644
--- a/pkgs/tools/networking/ivpn/default.nix
+++ b/pkgs/tools/networking/ivpn/default.nix
@@ -12,6 +12,7 @@
   iptables,
   gawk,
   util-linux,
+  nix-update-script,
 }:
 
 builtins.mapAttrs
@@ -47,6 +48,8 @@ builtins.mapAttrs
           mv $out/bin/{${attrs.modRoot},${pname}}
         '';
 
+        passthru.updateScript = nix-update-script { };
+
         meta = {
           description = "Official IVPN Desktop app";
           homepage = "https://www.ivpn.net/apps";
