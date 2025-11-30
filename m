From: "Davis Schirmer" <git@djds.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] nixos/incus: add zstd to serverBinPath
Date: Sun, 30 Nov 2025 21:32:13 +0000
Message-ID: <466666.patch.e5bc5bf4ab16@nixpkgs.nixlore.dev>
In-Reply-To: <466666@nixpkgs.nixlore.dev>
References: <466666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466666/commits/e5bc5bf4ab16b2c1bfd32a7243efd3d04eb2d0e6
X-GitHub-Login: djds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

zstd is a supported compression algo for images:
https://linuxcontainers.org/incus/docs/main/server_config/#server-options-images
---
 nixos/modules/virtualisation/incus.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/virtualisation/incus.nix b/nixos/modules/virtualisation/incus.nix
index 47483b84872d..311a5860c750 100644
--- a/nixos/modules/virtualisation/incus.nix
+++ b/nixos/modules/virtualisation/incus.nix
@@ -57,6 +57,7 @@ let
         virtiofsd
         xdelta
         xz
+        zstd
       ]
       ++ lib.optionals (lib.versionAtLeast cfg.package.version "6.3.0") [
         skopeo
