From: "Clara Engler" <cve@cve.cx>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] nixos/bird: Add birdc sudo(8) wrapper
Date: Sat, 25 Jul 2026 14:04:18 +0000
Message-ID: <545617.patch.34c3b9205662@nixpkgs.nixlore.dev>
In-Reply-To: <545617@nixpkgs.nixlore.dev>
References: <545617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545617/commits/34c3b920566295c21f0e852dbce83a7ee7f65e00
X-GitHub-Login: cvengler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This commit adds a sudo(8) wrapper similar to services.akkoma.installWrapper,
which wraps the stock birdc program in a wrapper so that it gets executed
with "sudo -u bird".

With this, it prevents accidential runs of this as the super user, as
access to the BIRD control socket either requires being the bird user,
in the bird group, or the super user.

An alternative includes simply adding the respective users to the bird
group manually, although I personally dislike the idea, as it does not
provide password prompts and such when touching something as critical as
the BGP daemon.

For backwards compatibility, the wrapper is disabled by default right now.
---
 .../manual/release-notes/rl-2611.section.md   |  2 ++
 nixos/modules/services/networking/bird.nix    | 23 ++++++++++++++++++-
 2 files changed, 24 insertions(+), 1 deletion(-)

diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
index 2b7750602776..cea234c9f8bb 100644
--- a/nixos/doc/manual/release-notes/rl-2611.section.md
+++ b/nixos/doc/manual/release-notes/rl-2611.section.md
@@ -136,6 +136,8 @@
 
 - `security.run0.enableSudoAlias` now uses the `run0-sudo-shim` instead of a shell-script to improve compatibility.
 
+- Added `services.bird.installWrapper` which puts `birdc` behind a `sudo(8)` wrapper.
+
 - With `system.etc.overlay.mutable = false`, NixOS now ships an empty `/etc/machine-id` in the image. Previously the file was absent and systemd logged `System cannot boot: Missing /etc/machine-id and /etc/ is read-only` while `ConditionFirstBoot` fired on every boot. With this change, systemd now overlays a transient ID from `/run/machine-id` for the session, and `systemd-machine-id-commit.service` has `ConditionFirstBoot` so it writes the machine-id through to a persistent backing file when one is bind-mounted over `/etc/machine-id`. To persist the machine-id across reboots, bind-mount a writable file containing `uninitialized` over `/etc/machine-id` from the initrd, or set `systemd.machine_id=` on the kernel command line (use `systemd.machine_id=firmware` to derive a stable ID on hardware that supports it).
 
 - `security.run0.persistentAuth` options have been added to support persistent Authentication of session. Timeout configurable via `security.polkit.settings.Polkitd.ExpirationSeconds`.
diff --git a/nixos/modules/services/networking/bird.nix b/nixos/modules/services/networking/bird.nix
index d833e4803f92..e14dd10dfed6 100644
--- a/nixos/modules/services/networking/bird.nix
+++ b/nixos/modules/services/networking/bird.nix
@@ -20,6 +20,14 @@ let
     "CAP_NET_BIND_SERVICE"
     "CAP_NET_RAW"
   ];
+  userWrapper = pkgs.writeShellApplication {
+    name = "birdc";
+    text = ''
+      exec sudo -u bird \
+        "${lib.getExe' cfg.package "birdc"}" \
+        "$@"
+    '';
+  };
 in
 {
   ###### interface
@@ -65,6 +73,19 @@ in
           build time checking.
         '';
       };
+      installWrapper = mkOption {
+        type = types.bool;
+        default = false;
+        description = ''
+          Whether to install a sudo(8) wrapper around `birdc`, ensuring that the
+          command is executed as the `bird` user and not (accidentially) as
+          root.
+
+          An alternative would be to add the respective users to the bird group
+          manually instead of using sudo(8), which may or may not be preferred
+          depending on the use case.
+        '';
+      };
     };
   };
 
@@ -77,7 +98,7 @@ in
 
   ###### implementation
   config = mkIf cfg.enable {
-    environment.systemPackages = [ cfg.package ];
+    environment.systemPackages = (lib.optional cfg.installWrapper userWrapper) ++ [ cfg.package ];
 
     environment.etc."bird/bird.conf".source = pkgs.writeTextFile {
       name = "bird";
