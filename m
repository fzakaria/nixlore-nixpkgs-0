From: "r-vdp" <ramses@well-founded.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/switchable-system: improve error message in case switch inhibitors changed
Date: Tue, 06 Jan 2026 21:51:44 +0000
Message-ID: <477561.patch.2c3ee7a8f3e3@nixpkgs.nixlore.dev>
In-Reply-To: <477561@nixpkgs.nixlore.dev>
References: <477561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477561/commits/2c3ee7a8f3e36727297dfa44e3ce9fd70f7e6ad6
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/system/activation/switchable-system.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/system/activation/switchable-system.nix b/nixos/modules/system/activation/switchable-system.nix
index 380b52b6825d..c7261a8336a6 100644
--- a/nixos/modules/system/activation/switchable-system.nix
+++ b/nixos/modules/system/activation/switchable-system.nix
@@ -128,9 +128,10 @@
             echo
             echo "The new configuration contains changes to packages that were"
             echo "listed as switch inhibitors."
+            echo "You probably want to run 'nixos-rebuild boot' and reboot your system."
             echo
             echo "If you really want to switch into this configuration directly, then"
-            echo "you can set NIXOS_NO_CHECK=1 to ignore these pre-switch checks."
+            echo "you can set NIXOS_NO_CHECK=1 to ignore pre-switch checks."
             echo
             echo "WARNING: doing so might cause the switch to fail or your system to become unstable."
             echo
