From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/mpd: don't raise openFirewall warning for bind_to_address sockets
Date: Tue, 16 Dec 2025 08:21:56 +0000
Message-ID: <471284.patch.a045ccb79951@nixpkgs.nixlore.dev>
In-Reply-To: <471284@nixpkgs.nixlore.dev>
References: <471284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471284/commits/a045ccb7995146491251212eaf95bfdb79cc78c4
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/audio/mpd.nix | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/nixos/modules/services/audio/mpd.nix b/nixos/modules/services/audio/mpd.nix
index 1557769b6219..d21dcdac9b03 100644
--- a/nixos/modules/services/audio/mpd.nix
+++ b/nixos/modules/services/audio/mpd.nix
@@ -371,10 +371,13 @@ in
     warnings =
       lib.optional
         (
-          !(builtins.elem cfg.settings.bind_to_address [
-            "localhost"
-            "127.0.0.1"
-          ])
+          !(
+            (builtins.elem cfg.settings.bind_to_address [
+              "localhost"
+              "127.0.0.1"
+            ])
+            || (lib.hasPrefix "/" cfg.settings.bind_to_address)
+          )
           && !cfg.openFirewall
         )
         "Using '${cfg.settings.bind_to_address}' as services.mpd.settings.bind_to_address without enabling services.mpd.openFirewall, might prevent you from accessing MPD from other clients.";
