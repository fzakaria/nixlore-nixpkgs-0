From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/mpd: fix warning evaluation of bind_to_address
Date: Tue, 16 Dec 2025 08:21:55 +0000
Message-ID: <471284.patch.3248e1734651@nixpkgs.nixlore.dev>
In-Reply-To: <471284@nixpkgs.nixlore.dev>
References: <471284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471284/commits/3248e173465109a4cde8c6d15c7618748c574a9e
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/audio/mpd.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/audio/mpd.nix b/nixos/modules/services/audio/mpd.nix
index 1a58732ca944..1557769b6219 100644
--- a/nixos/modules/services/audio/mpd.nix
+++ b/nixos/modules/services/audio/mpd.nix
@@ -371,13 +371,13 @@ in
     warnings =
       lib.optional
         (
-          !(builtins.elem cfg.bind_to_address [
+          !(builtins.elem cfg.settings.bind_to_address [
             "localhost"
             "127.0.0.1"
           ])
           && !cfg.openFirewall
         )
-        "Using '${cfg.bind_to_address}' as services.mpd.settings.bind_to_address without enabling services.mpd.openFirewall, might prevent you from accessing MPD from other clients.";
+        "Using '${cfg.settings.bind_to_address}' as services.mpd.settings.bind_to_address without enabling services.mpd.openFirewall, might prevent you from accessing MPD from other clients.";
 
     # install mpd units
     systemd.packages = [ pkgs.mpd ];
