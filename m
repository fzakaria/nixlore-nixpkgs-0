From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/plasma6: only install skanpage
Date: Thu, 12 Mar 2026 12:00:53 +0000
Message-ID: <499240.patch.c74d93996d96@nixpkgs.nixlore.dev>
In-Reply-To: <499240@nixpkgs.nixlore.dev>
References: <499240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499240/commits/c74d93996d9603c7107459c9623b823b9542e964
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

skanlite is extremely minimal and duplicates functionality.
Users that want it can explicitly opt out of skanpage and install
skanlite instead.
---
 nixos/modules/services/desktop-managers/plasma6.nix | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/nixos/modules/services/desktop-managers/plasma6.nix b/nixos/modules/services/desktop-managers/plasma6.nix
index 728112455cc3..0520182be2f3 100644
--- a/nixos/modules/services/desktop-managers/plasma6.nix
+++ b/nixos/modules/services/desktop-managers/plasma6.nix
@@ -212,10 +212,7 @@ in
       ++ lib.optional config.services.pipewire.pulse.enable plasma-pa
       ++ lib.optional config.powerManagement.enable powerdevil
       ++ lib.optional config.services.printing.enable print-manager
-      ++ lib.optionals config.hardware.sane.enable [
-        skanlite
-        skanpage
-      ]
+      ++ lib.optional config.hardware.sane.enable skanpage
       ++ lib.optional config.services.colord.enable colord-kde
       ++ lib.optional config.services.hardware.bolt.enable plasma-thunderbolt
       ++ lib.optional config.services.samba.enable kdenetwork-filesharing
