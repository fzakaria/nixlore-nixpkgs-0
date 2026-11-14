From: "nikstur" <nikstur@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] fuse: remove udevCheckHook
Date: Sat, 14 Nov 2026 18:16:22 +0000
Message-ID: <588294.patch.8512f847d355@nixpkgs.nixlore.dev>
In-Reply-To: <588294@nixpkgs.nixlore.dev>
References: <588294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588294/commits/8512f847d355a010d5f0726a4470f430e480d16b
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

udevCheckHook depends on systemdMinimal and thus introduces the need for
a third intermediate systemd build. Remove it, to make it easier to
build systemd.
---
 pkgs/os-specific/linux/fuse/common.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/os-specific/linux/fuse/common.nix b/pkgs/os-specific/linux/fuse/common.nix
index a5009b916617..cfbaf4cb2a58 100644
--- a/pkgs/os-specific/linux/fuse/common.nix
+++ b/pkgs/os-specific/linux/fuse/common.nix
@@ -14,7 +14,8 @@
   pkg-config,
   autoreconfHook,
   runtimeShell,
-  udevCheckHook,
+  # This package should not depend on udevCheckHook as it's in the systemd
+  # closure and would introduce another systemd build.
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -40,8 +41,7 @@ stdenv.mkDerivation (finalAttrs: {
     meson
     ninja
     pkg-config
-  ]
-  ++ lib.optionals (!stdenv.hostPlatform.isMusl) [ udevCheckHook ]; # inf rec on musl, so skip
+  ];
 
   outputs = [
     "bin"
