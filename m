From: "Michail K" <git@michaili.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/plasma6: install skanlite & skanpage if SANE is enabled
Date: Sun, 22 Feb 2026 17:31:00 +0000
Message-ID: <493086.patch.1768f9c4d32e@nixpkgs.nixlore.dev>
In-Reply-To: <493086@nixpkgs.nixlore.dev>
References: <493086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493086/commits/1768f9c4d32e974d8d6af788133140162f1de4c6
X-GitHub-Login: MichailiK
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Similarly to how enabling CUPS/printing installs KDE's print manager, enabling SANE should install skanlite & skanpage to provide a GUI frontend for scanning.
---
 nixos/modules/services/desktop-managers/plasma6.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/nixos/modules/services/desktop-managers/plasma6.nix b/nixos/modules/services/desktop-managers/plasma6.nix
index 9abce8d7ebba..728112455cc3 100644
--- a/nixos/modules/services/desktop-managers/plasma6.nix
+++ b/nixos/modules/services/desktop-managers/plasma6.nix
@@ -212,6 +212,10 @@ in
       ++ lib.optional config.services.pipewire.pulse.enable plasma-pa
       ++ lib.optional config.powerManagement.enable powerdevil
       ++ lib.optional config.services.printing.enable print-manager
+      ++ lib.optionals config.hardware.sane.enable [
+        skanlite
+        skanpage
+      ]
       ++ lib.optional config.services.colord.enable colord-kde
       ++ lib.optional config.services.hardware.bolt.enable plasma-thunderbolt
       ++ lib.optional config.services.samba.enable kdenetwork-filesharing
