From: "Mynacol" <Mynacol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/43] nixos/btrfs: Add option to limit scrub throughput
Date: Tue, 14 Oct 2025 04:44:15 +0000
Message-ID: <451864.patch.e07671cc0d1f@nixpkgs.nixlore.dev>
In-Reply-To: <451864@nixpkgs.nixlore.dev>
References: <451864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451864/commits/e07671cc0d1f4c40ea1c5f9685275b16ba28a8c3
X-GitHub-Login: auscyber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/tasks/filesystems/btrfs.nix | 14 +++++++++++++-
 1 file changed, 13 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/tasks/filesystems/btrfs.nix b/nixos/modules/tasks/filesystems/btrfs.nix
index 92d5ffd00d6f..9d3039fccbfb 100644
--- a/nixos/modules/tasks/filesystems/btrfs.nix
+++ b/nixos/modules/tasks/filesystems/btrfs.nix
@@ -65,6 +65,16 @@ in
         '';
       };
 
+      limit = mkOption {
+        default = null;
+        type = types.nullOr (types.strMatching "[0-9]+[KMGT]?");
+        example = "100M";
+        description = ''
+          The scrub throughput limit applied on all scrubbed filesystems.
+          The value is bytes per second, and accepts the usual KMGT prefixes.
+        '';
+      };
+
     };
   };
 
@@ -185,7 +195,9 @@ in
                 Type = "simple";
                 Nice = 19;
                 IOSchedulingClass = "idle";
-                ExecStart = "${pkgs.btrfs-progs}/bin/btrfs scrub start -B ${fs}";
+                ExecStart = "${pkgs.btrfs-progs}/bin/btrfs scrub start -B ${
+                  lib.optionalString (cfgScrub.limit != null) "--limit ${cfgScrub.limit}"
+                } ${fs}";
                 # if the service is stopped before scrub end, cancel it
                 ExecStop = pkgs.writeShellScript "btrfs-scrub-maybe-cancel" ''
                   (${pkgs.btrfs-progs}/bin/btrfs scrub status ${fs} | ${pkgs.gnugrep}/bin/grep finished) || ${pkgs.btrfs-progs}/bin/btrfs scrub cancel ${fs}
