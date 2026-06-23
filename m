From: "phaer" <phaer@phaer.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/12] nixos/config-file-option: document platform import requirement
Date: Tue, 23 Jun 2026 16:13:09 +0000
Message-ID: <534637.patch.3985bde181fe@nixpkgs.nixlore.dev>
In-Reply-To: <534637@nixpkgs.nixlore.dev>
References: <534637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534637/commits/3985bde181fed2e0206ec67133fcb278b0806e7b
X-GitHub-Login: DazWorrall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/image/config-file-option.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/nixos/modules/image/config-file-option.nix b/nixos/modules/image/config-file-option.nix
index 2e96f47b09ce..baf90fdf00d2 100644
--- a/nixos/modules/image/config-file-option.nix
+++ b/nixos/modules/image/config-file-option.nix
@@ -11,6 +11,13 @@
       used when switching to a new configuration.
       Image builders set a builder-specific default; if set to `null` and no
       builder default applies, no configuration file is installed.
+
+      When overriding this, make sure the configuration imports the module
+      for the target platform (e.g.
+      `"''${modulesPath}/virtualisation/amazon-image.nix"`) and preserves any
+      settings the builder default would emit (such as `ec2.efi` or
+      `networking.hostId` for ZFS-based EC2 images); otherwise the resulting
+      machine may fail to rebuild or boot after `nixos-rebuild`.
     '';
   };
 }
