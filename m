From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] installer/cd-dvd/channel: support channel init without sandboxing
Date: Mon, 02 Nov 2026 19:12:56 +0000
Message-ID: <582361.patch.1013bf3ca998@nixpkgs.nixlore.dev>
In-Reply-To: <582361@nixpkgs.nixlore.dev>
References: <582361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582361/commits/1013bf3ca998dd4882764a0c5e69334fdad70311
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/installer/cd-dvd/channel.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/installer/cd-dvd/channel.nix b/nixos/modules/installer/cd-dvd/channel.nix
index f8a1393e72b2..1dd0e32d3043 100644
--- a/nixos/modules/installer/cd-dvd/channel.nix
+++ b/nixos/modules/installer/cd-dvd/channel.nix
@@ -44,6 +44,10 @@ in
     // {
       default = true;
     };
+
+  options.system.installer.channel.disableSandbox =
+    lib.mkEnableOption "disabling the Nix build sandbox when initializing the bundled channel";
+
   config = lib.mkIf config.system.installer.channel.enable {
     # Pin the nixpkgs flake in the installer to our cleaned up nixpkgs source.
     # FIXME: this might be surprising and is really only needed for offline installations,
@@ -89,7 +93,7 @@ in
           echo "unpacking the NixOS/Nixpkgs sources..."
           mkdir -p /nix/var/nix/profiles/per-user/root
           ${lib.getExe' config.nix.package.out "nix-env"} -p /nix/var/nix/profiles/per-user/root/channels \
-            -i ${channelSources} --quiet --option build-use-substitutes false
+            -i ${channelSources} --quiet --option build-use-substitutes false${lib.optionalString config.system.installer.channel.disableSandbox " --option sandbox false"}
           mkdir -m 0700 -p /root/.nix-defexpr
           ln -sfvT /nix/var/nix/profiles/per-user/root/channels /root/.nix-defexpr/channels
           mkdir -m 0755 -p /var/lib/nixos
