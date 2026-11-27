From: "Alexander Foremny" <aforemny@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] nixos/xpra: fix service failing to start
Date: Fri, 27 Nov 2026 23:27:35 +0000
Message-ID: <594383.patch.eb313887057e@nixpkgs.nixlore.dev>
In-Reply-To: <594383@nixpkgs.nixlore.dev>
References: <594383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594383/commits/eb313887057ee16d2cab1fbac6ebb91809460747
X-GitHub-Login: berquist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Closes #180435
---
 nixos/modules/services/x11/display-managers/xpra.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/x11/display-managers/xpra.nix b/nixos/modules/services/x11/display-managers/xpra.nix
index d7d31e6fc428..742b0cdb4948 100644
--- a/nixos/modules/services/x11/display-managers/xpra.nix
+++ b/nixos/modules/services/x11/display-managers/xpra.nix
@@ -317,7 +317,7 @@ in
         --pulseaudio=no \
         ${optionalString (cfg.pulseaudio) "--sound-source=pulse"} \
         --socket-dirs=/run/xpra \
-        --xvfb="xpra_Xdummy ${concatStringsSep " " dmcfg.xserverArgs}" \
+        --xvfb="${pkgs.xorg-server}/bin/Xorg ${concatStringsSep " " dmcfg.xserverArgs}" \
         ${optionalString (cfg.bindTcp != null) "--bind-tcp=${cfg.bindTcp}"} \
         --auth=${cfg.auth} \
         ${concatStringsSep " " cfg.extraOptions}
