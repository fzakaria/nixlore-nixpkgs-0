From: "herbslice" <77557928+herbslice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/installer/plasma6: disable KWallet in live ISO to unblock Wi-Fi auth
Date: Sat, 11 Apr 2026 15:12:11 +0000
Message-ID: <508999.patch.16b94ccc49ee@nixpkgs.nixlore.dev>
In-Reply-To: <508999@nixpkgs.nixlore.dev>
References: <508999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508999/commits/16b94ccc49eed1f7104168276a25930735c8adfa
X-GitHub-Login: herbslice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The Plasma 6 graphical installer ISO auto-logs-in user `nixos` with no
password. nixpkgs wires up pam_kwallet5 for Plasma 6, but with no login
password the wallet has nothing to unlock with and stays locked — so
when plasma-nm goes through the Secret Service path to store a Wi-Fi
PSK from the NetworkManager applet, the call blocks and the installer
GUI hangs on "waiting for authorization".

The live session has no secrets worth persisting, so disable KWallet
outright via /etc/xdg/kwalletrc. Verified on a ThinkPad live boot from
USB: the Plasma NM applet can now create connections and connect.

Fixes #219346
---
 .../installation-cd-graphical-calamares-plasma6.nix    | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/nixos/modules/installer/cd-dvd/installation-cd-graphical-calamares-plasma6.nix b/nixos/modules/installer/cd-dvd/installation-cd-graphical-calamares-plasma6.nix
index 250c4ed73d87..35ccc0948df0 100644
--- a/nixos/modules/installer/cd-dvd/installation-cd-graphical-calamares-plasma6.nix
+++ b/nixos/modules/installer/cd-dvd/installation-cd-graphical-calamares-plasma6.nix
@@ -54,4 +54,14 @@
       }
     '';
 
+  # Auto-login leaves pam_kwallet with no password to unlock the wallet,
+  # so plasma-nm blocks indefinitely when saving Wi-Fi PSKs via Secret
+  # Service and the installer GUI hangs on "waiting for authorization".
+  # The live session has no secrets worth persisting.
+  # https://github.com/NixOS/nixpkgs/issues/219346
+  environment.etc."xdg/kwalletrc".text = ''
+    [Wallet]
+    Enabled=false
+  '';
+
 }
