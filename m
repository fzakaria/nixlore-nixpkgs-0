From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 091/100] nixos/gnome-initial-setup: Create group
Date: Sat, 06 Sep 2025 17:35:55 +0000
Message-ID: <440720.patch.1ce3226d1579@nixpkgs.nixlore.dev>
In-Reply-To: <440720@nixpkgs.nixlore.dev>
References: <440720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440720/commits/1ce3226d1579a8d5143664f96e519d29ed1498fb
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

User is now created dynamically by GDM (though we did not create it ourselves previously):

https://github.com/GNOME/gnome-initial-setup/commit/3ced516c03c5267d0b11dc8649e837f05fc8bfa3
---
 .../modules/services/desktops/gnome/gnome-initial-setup.nix  | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/nixos/modules/services/desktops/gnome/gnome-initial-setup.nix b/nixos/modules/services/desktops/gnome/gnome-initial-setup.nix
index e0241f02b969..81779c282db2 100644
--- a/nixos/modules/services/desktops/gnome/gnome-initial-setup.nix
+++ b/nixos/modules/services/desktops/gnome/gnome-initial-setup.nix
@@ -89,6 +89,11 @@ in
     programs.dconf.profiles.gnome-initial-setup.databases = [
       "${pkgs.gnome-initial-setup}/share/gnome-initial-setup/initial-setup-dconf-defaults"
     ];
+
+    users = {
+      # TODO: switch to using provided gnome-initial-setup sysusers.d
+      groups.gnome-initial-setup = { };
+    };
   };
 
 }
