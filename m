From: "nikstur" <nikstur@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/9] systemd: remove superfluous rm of rpm files
Date: Sun, 12 Apr 2026 17:38:30 +0000
Message-ID: <509324.patch.a423c2b8b516@nixpkgs.nixlore.dev>
In-Reply-To: <509324@nixpkgs.nixlore.dev>
References: <509324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509324/commits/a423c2b8b516ed9e2f80d365e1046c7af2553c37
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We disable building the rpm artifacts via meson. This was accidentally
left over and did nothing.
---
 pkgs/os-specific/linux/systemd/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/os-specific/linux/systemd/default.nix b/pkgs/os-specific/linux/systemd/default.nix
index 087d88493550..4fc21be6e124 100644
--- a/pkgs/os-specific/linux/systemd/default.nix
+++ b/pkgs/os-specific/linux/systemd/default.nix
@@ -614,8 +614,6 @@ stdenv.mkDerivation (finalAttrs: {
 
       # For compatibility with dependents that use sbin instead of bin.
       ln -s bin "$out/sbin"
-
-      rm -rf $out/etc/rpm
     ''
     + lib.optionalString (!withKernelInstall) ''
       # "kernel-install" shouldn't be used on NixOS.
