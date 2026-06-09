From: "r-vdp" <ramses@well-founded.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nixos/etc-overlay: fix machine-id-commit on first-boot when /etc is RO
Date: Tue, 09 Jun 2026 13:55:06 +0000
Message-ID: <529950.patch.86a665d5b6f7@nixpkgs.nixlore.dev>
In-Reply-To: <529950@nixpkgs.nixlore.dev>
References: <529950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529950/commits/86a665d5b6f7ffd20638ff9c617d41204bd8ad7b
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The upstream unit has ConditionPathIsReadWrite=/etc, which is always
false on the read-only overlay, so the previous commit alone requires
users that want persistence to override the conditions themselves before
the generated ID can be written back.

Use ConditionFirstBoot instead, with the empty placeholder
first-boot is "no" and commit stays skipped, but when a writable
file containing "uninitialized" is bind-mounted over /etc/machine-id,
first-boot is "yes" once and commit writes the ID through the bind.
---
 nixos/modules/system/etc/etc-activation.nix | 19 +++++++++++++++++++
 1 file changed, 19 insertions(+)

diff --git a/nixos/modules/system/etc/etc-activation.nix b/nixos/modules/system/etc/etc-activation.nix
index 873a53fdae6c..6cff22a1c0c6 100644
--- a/nixos/modules/system/etc/etc-activation.nix
+++ b/nixos/modules/system/etc/etc-activation.nix
@@ -194,6 +194,25 @@
         text = "";
         mode = "0444";
       };
+
+      # The upstream unit has ConditionPathIsReadWrite=/etc, which is always
+      # false here. Replace it with ConditionFirstBoot: with the empty
+      # placeholder above first-boot is "no" and commit stays skipped, but
+      # when a persistence module bind-mounts a writable file containing
+      # "uninitialized" over /etc/machine-id, first-boot is "yes" once and
+      # commit writes the generated ID through the bind mount.
+      #
+      # An empty Condition*= assignment resets *all* condition types, and
+      # this attrset is serialised in key order, so the reset goes through
+      # ConditionFirstBoot (sorts first) and we re-add the upstream
+      # ConditionPathIsMountPoint afterwards.
+      systemd.services.systemd-machine-id-commit.unitConfig = {
+        ConditionFirstBoot = lib.mkDefault [
+          ""
+          "true"
+        ];
+        ConditionPathIsMountPoint = lib.mkDefault "/etc/machine-id";
+      };
     })
 
   ];
