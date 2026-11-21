From: "prtzl" <matej.blagsic@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] throttled: add upower runtime dependency
Date: Sat, 21 Nov 2026 22:44:21 +0000
Message-ID: <591509.patch.bb5db41eb9d0@nixpkgs.nixlore.dev>
In-Reply-To: <591509@nixpkgs.nixlore.dev>
References: <591509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591509/commits/bb5db41eb9d052622b387be1001e57683e80f9d6
X-GitHub-Login: prtzl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/hardware/throttled.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/nixos/modules/services/hardware/throttled.nix b/nixos/modules/services/hardware/throttled.nix
index 1e986becc3bb..6f917084fe29 100644
--- a/nixos/modules/services/hardware/throttled.nix
+++ b/nixos/modules/services/hardware/throttled.nix
@@ -25,9 +25,13 @@ in
     # The upstream package has this in Install, but that's not enough, see the NixOS manual
     systemd.services.throttled = {
       wantedBy = [ "multi-user.target" ];
+      requires = [ "upower.service" ];
+      after = [ "upower.service" ];
       restartTriggers = [ config.environment.etc."throttled.conf".source ];
     };
 
+    services.upower.enable = true;
+
     environment.etc."throttled.conf".source =
       if cfg.extraConfig != "" then
         pkgs.writeText "throttled.conf" cfg.extraConfig
