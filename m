From: "Ilan Joselevich" <personal@ilanjoselevich.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/11] nixos/amazon-image: make the Limine boot entry reproducible
Date: Mon, 02 Nov 2026 17:25:28 +0000
Message-ID: <582325.patch.8a9f76849e28@nixpkgs.nixlore.dev>
In-Reply-To: <582325@nixpkgs.nixlore.dev>
References: <582325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582325/commits/8a9f76849e28c105741fcd4f82285a9ea03cbbb8
X-GitHub-Login: Kranzes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude:claude-opus-5-5
---
 nixos/maintainers/scripts/ec2/amazon-image.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/maintainers/scripts/ec2/amazon-image.nix b/nixos/maintainers/scripts/ec2/amazon-image.nix
index 9bce429bb062..7ac6d055ee07 100644
--- a/nixos/maintainers/scripts/ec2/amazon-image.nix
+++ b/nixos/maintainers/scripts/ec2/amazon-image.nix
@@ -75,6 +75,8 @@ let
       # Set up /nix/var/nix and root's channel the way nixos-install does.
       mkdir -p nix-state/profiles
       ln -s ${toplevel} nix-state/profiles/system-1-link
+      # Limine shows its mtime as the build date.
+      touch -h -d "@$SOURCE_DATE_EPOCH" nix-state/profiles/system-1-link
       ln -s system-1-link nix-state/profiles/system
       ${optionalString config.nix.enable ''
         NIX_STATE_DIR=$PWD/nix-state ${lib.getExe' config.nix.package.out "nix-store"} --load-db \
