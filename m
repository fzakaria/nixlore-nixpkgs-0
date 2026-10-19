From: "Will Fancher" <elvishjerricco@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 035/100] nixos/multipath: Drop from stage 1
Date: Mon, 19 Oct 2026 04:21:20 +0000
Message-ID: <575840.patch.3bab63aca78c@nixpkgs.nixlore.dev>
In-Reply-To: <575840@nixpkgs.nixlore.dev>
References: <575840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575840/commits/3bab63aca78cc53e4d085c5edf001f71102fc2ee
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/doc/manual/release-notes/rl-2611.section.md |  2 ++
 nixos/modules/services/networking/multipath.nix   | 14 --------------
 2 files changed, 2 insertions(+), 14 deletions(-)

diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
index 69f3ec774e6c..3bdf71917df5 100644
--- a/nixos/doc/manual/release-notes/rl-2611.section.md
+++ b/nixos/doc/manual/release-notes/rl-2611.section.md
@@ -358,6 +358,8 @@
 
 - `sing-box` has been updated to 1.14.0, which has removed some deprecated options. See [upstream documentation](https://sing-box.sagernet.org/migration/) for details and migration options.
 
+- `services.multipath.enable` no longer has any stage 1 implementation due to the removal of scripted stage 1.
+
 - `services.pfix-srsd` and the supporting `pfixtools` package have been removed, as the project is dormant and does not support pcre2. `services.postsrsd` is the recommended replacement for Sender Rewriting Scheme support with Postfix.
 
 - `services.quake3-server.port` has been removed in favor of the structured [](#opt-services.quake3-server.settings.net_port) option. Use `services.quake3-server.settings.net_port` to set any custom UDP port directly.
diff --git a/nixos/modules/services/networking/multipath.nix b/nixos/modules/services/networking/multipath.nix
index 5fef5725f9e0..49bd6c62caf2 100644
--- a/nixos/modules/services/networking/multipath.nix
+++ b/nixos/modules/services/networking/multipath.nix
@@ -612,19 +612,5 @@ in
       "dm-multipath"
       "dm-service-time"
     ];
-
-    # We do not have systemd in stage-1 boot so must invoke `multipathd`
-    # with the `-1` argument which disables systemd calls. Invoke `multipath`
-    # to display the multipath mappings in the output of `journalctl -b`.
-    # TODO: Implement for systemd stage 1
-    boot.initrd.kernelModules = [
-      "dm-multipath"
-      "dm-service-time"
-    ];
-    boot.initrd.postDeviceCommands = mkIf (!config.boot.initrd.systemd.enable) ''
-      modprobe -a dm-multipath dm-service-time
-      multipathd -s
-      (set -x && sleep 1 && multipath -ll)
-    '';
   };
 }
