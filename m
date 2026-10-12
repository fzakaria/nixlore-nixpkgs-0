From: "Will Fancher" <elvishjerricco@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/61] nixos/channel: Remove sandbox hack
Date: Mon, 12 Oct 2026 01:05:10 +0000
Message-ID: <573038.patch.0d9b91bafd1f@nixpkgs.nixlore.dev>
In-Reply-To: <573038@nixpkgs.nixlore.dev>
References: <573038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573038/commits/0d9b91bafd1f985324e355e37815ebba789d45c9
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This was added to deal with some bug in Nix from long ago (note: a bug
in the Nix in the nixos config, not the Nix used to evaluate the
config).
---
 nixos/modules/installer/cd-dvd/channel.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/nixos/modules/installer/cd-dvd/channel.nix b/nixos/modules/installer/cd-dvd/channel.nix
index ce02bec09c6b..f8a1393e72b2 100644
--- a/nixos/modules/installer/cd-dvd/channel.nix
+++ b/nixos/modules/installer/cd-dvd/channel.nix
@@ -89,8 +89,7 @@ in
           echo "unpacking the NixOS/Nixpkgs sources..."
           mkdir -p /nix/var/nix/profiles/per-user/root
           ${lib.getExe' config.nix.package.out "nix-env"} -p /nix/var/nix/profiles/per-user/root/channels \
-            -i ${channelSources} --quiet --option build-use-substitutes false \
-            ${lib.optionalString config.boot.initrd.systemd.enable "--option sandbox false"} # There's an issue with pivot_root
+            -i ${channelSources} --quiet --option build-use-substitutes false
           mkdir -m 0700 -p /root/.nix-defexpr
           ln -sfvT /nix/var/nix/profiles/per-user/root/channels /root/.nix-defexpr/channels
           mkdir -m 0755 -p /var/lib/nixos
