From: "Jon Seager" <jon@sgrs.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] nixos/homepage-dashboard: add support for `proxmox` config
Date: Mon, 04 Aug 2025 12:28:33 +0000
Message-ID: <430906.patch.0e2015ef187b@nixpkgs.nixlore.dev>
In-Reply-To: <430906@nixpkgs.nixlore.dev>
References: <430906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430906/commits/0e2015ef187b38291b77440aee7f1d6390c50735
X-GitHub-Login: jnsgruk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The upstream project recently added support for
a new configuration file named `proxmox.yaml`.

Without adding this, the server can fail to start
since it tries to create the file `proxmox.yaml`
but fails because `/etc` is read-only.

See https://gethomepage.dev/configs/proxmox/ for
details of the feature, which is handled here
similiarly to docker/kubernetes configs.
---
 nixos/modules/services/misc/homepage-dashboard.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/nixos/modules/services/misc/homepage-dashboard.nix b/nixos/modules/services/misc/homepage-dashboard.nix
index 07ccf7112d05..827c0f1b1590 100644
--- a/nixos/modules/services/misc/homepage-dashboard.nix
+++ b/nixos/modules/services/misc/homepage-dashboard.nix
@@ -191,6 +191,16 @@ in
         default = { };
       };
 
+      proxmox = lib.mkOption {
+        inherit (settingsFormat) type;
+        description = ''
+          Homepage proxmox configuration.
+
+          See <https://gethomepage.dev/configs/proxmox/>.
+        '';
+        default = { };
+      };
+
       settings = lib.mkOption {
         inherit (settingsFormat) type;
         description = ''
@@ -215,6 +225,7 @@ in
       "homepage-dashboard/services.yaml".source = settingsFormat.generate "services.yaml" cfg.services;
       "homepage-dashboard/settings.yaml".source = settingsFormat.generate "settings.yaml" cfg.settings;
       "homepage-dashboard/widgets.yaml".source = settingsFormat.generate "widgets.yaml" cfg.widgets;
+      "homepage-dashboard/proxmox.yaml".source = settingsFormat.generate "proxmox.yaml" cfg.proxmox;
     };
 
     systemd.services.homepage-dashboard = {
