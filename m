From: =?utf-8?q?L=C6=B0=C6=A1ng_Vi=E1=BB=87t_Ho=C3=A0ng?= <tcm4095@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/kmscon: spawn kmscon on tty1 only if the display manager is disabled
Date: Sun, 24 May 2026 08:56:17 +0000
Message-ID: <523569.patch.2582edbf66bc@nixpkgs.nixlore.dev>
In-Reply-To: <523569@nixpkgs.nixlore.dev>
References: <523569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523569/commits/2582edbf66bcddee914471a7d1e9c567989c8bb6
X-GitHub-Login: player131007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

 #513042 tried to do this, but used `systemd.services."getty.target"` instead of
 `systemd.targets.getty`, leading to kmscon being disabled unconditionally
---
 nixos/modules/services/ttys/kmscon.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/ttys/kmscon.nix b/nixos/modules/services/ttys/kmscon.nix
index 85b47e1b62ce..664e6e70badc 100644
--- a/nixos/modules/services/ttys/kmscon.nix
+++ b/nixos/modules/services/ttys/kmscon.nix
@@ -154,9 +154,14 @@ in
       aliases = [ "autovt@.service" ];
     };
 
+    systemd.additionalUpstreamSystemUnits = [
+      "getty.target"
+      "getty-pre.target"
+    ];
+
     # tty1 is special: logind does not spawn autovt@tty1, it expects a static
     # pull-in via getty.target. With getty@ suppressed, we must replace it.
-    systemd.services."getty.target".wants = lib.mkIf (!config.services.displayManager.enable) [
+    systemd.targets.getty.wants = lib.mkIf (!config.services.displayManager.enable) [
       "kmsconvt@tty1.service"
     ];
 
