From: "Colin" <colin@uninsane.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xfsprogs: remove `broken = stdenv.hostPlatform.isMusl`
Date: Tue, 27 Jan 2026 06:14:30 +0000
Message-ID: <484287.patch.bf10bcd3d272@nixpkgs.nixlore.dev>
In-Reply-To: <484287@nixpkgs.nixlore.dev>
References: <484287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484287/commits/bf10bcd3d27274185776e4b55abc29faa03bec78
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nix-build -A pkgsMusl.xfsprogs` succeeds on x86_64-linux build machine.
---
 pkgs/by-name/xf/xfsprogs/package.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/by-name/xf/xfsprogs/package.nix b/pkgs/by-name/xf/xfsprogs/package.nix
index 5215bb23ba86..d05b83e9280c 100644
--- a/pkgs/by-name/xf/xfsprogs/package.nix
+++ b/pkgs/by-name/xf/xfsprogs/package.nix
@@ -106,8 +106,5 @@ stdenv.mkDerivation rec {
       dezgeg
       ajs124
     ];
-    # error: ‘struct statx’ has no member named ‘stx_atomic_write_unit_min’ ‘stx_atomic_write_unit_max’ ‘stx_atomic_write_segments_max’
-    # remove if https://www.openwall.com/lists/musl/2024/10/23/6 gets merged
-    broken = stdenv.hostPlatform.isMusl;
   };
 }
