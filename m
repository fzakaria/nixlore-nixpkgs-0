From: "Luna Nova" <git@lunnova.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/i18n.inputMethod.ibus: add KDE to NotShowIn for ibusAutostart
Date: Thu, 15 Jan 2026 20:43:37 +0000
Message-ID: <480471.patch.cc95c3128ac7@nixpkgs.nixlore.dev>
In-Reply-To: <480471@nixpkgs.nixlore.dev>
References: <480471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480471/commits/cc95c3128ac7cd2293e26124e39eb9036aa8b1d5
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ibus on KDE should not be started automatically in this fashion,
ibus will pop up an obtrusive notification on start
asking to be added to KDE's virtual keyboard setting
instead.
---
 nixos/modules/i18n/input-method/ibus.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/i18n/input-method/ibus.nix b/nixos/modules/i18n/input-method/ibus.nix
index aec11b2362fc..eafd949efd73 100644
--- a/nixos/modules/i18n/input-method/ibus.nix
+++ b/nixos/modules/i18n/input-method/ibus.nix
@@ -25,7 +25,9 @@ let
       Type=Application
       Exec=${ibusPackage}/bin/ibus-daemon --daemonize --xim ${impanel}
       # GNOME will launch ibus using systemd
-      NotShowIn=GNOME;
+      # ibus complains loudly when launched from this autoStart file under KDE
+      # KDE will launch ibus from kwin if enabled in keyboard -> virtual keyboard
+      NotShowIn=GNOME;KDE;
     '';
   };
 in
