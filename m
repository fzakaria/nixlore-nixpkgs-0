From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 093/100] nixos/gnome-initial-setup: Adjust service dependencies
Date: Sat, 06 Sep 2025 17:35:57 +0000
Message-ID: <440720.patch.cf7ed31fe1bc@nixpkgs.nixlore.dev>
In-Reply-To: <440720@nixpkgs.nixlore.dev>
References: <440720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440720/commits/cf7ed31fe1bc9f2f4b8d1e563bd824f64dbbad47
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`gnome-initial-setup-copy-worker.service` was moved from `gnome-session.target.wants` to `basic.target.wants/` in GNOME 46.1:

https://github.com/GNOME/gnome-initial-setup/commit/34680e68e049c83eda8ea4dbd0ea3f2fbbf00c89

And now GNOME 49 moved it again to `graphical-session-pre.target.wants/`:

https://github.com/GNOME/gnome-initial-setup/commit/40c3de824c13f240e27567307b0ebaf4363e4f42
---
 nixos/modules/services/desktops/gnome/gnome-initial-setup.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/nixos/modules/services/desktops/gnome/gnome-initial-setup.nix b/nixos/modules/services/desktops/gnome/gnome-initial-setup.nix
index cf22fc7e5ce6..f12113251d6a 100644
--- a/nixos/modules/services/desktops/gnome/gnome-initial-setup.nix
+++ b/nixos/modules/services/desktops/gnome/gnome-initial-setup.nix
@@ -78,6 +78,9 @@ in
 
     systemd.user.targets."gnome-session".wants = [
       "gnome-initial-setup-copy-worker.service"
+    ];
+
+    systemd.user.targets."graphical-session-pre".wants = [
       "gnome-initial-setup-first-login.service"
     ];
 
