From: "whispers" <whispersofthedawn@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] cosmic-settings-daemon: use system zstd
Date: Tue, 03 Nov 2026 01:08:18 +0000
Message-ID: <582500.patch.28fa9e2e7c28@nixpkgs.nixlore.dev>
In-Reply-To: <582500@nixpkgs.nixlore.dev>
References: <582500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582500/commits/28fa9e2e7c28dae2d350f630e02ed4c4de2363c4
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

we now force rust packages/anything using the cargo setup hook to use
our system versions of some common libraries, including zstd. this fixes
the build on current staging-next.

https://hydra.nixos.org/build/351789632
---
 pkgs/by-name/co/cosmic-settings-daemon/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/co/cosmic-settings-daemon/package.nix b/pkgs/by-name/co/cosmic-settings-daemon/package.nix
index 4ae17a241671..2fa142450aa0 100644
--- a/pkgs/by-name/co/cosmic-settings-daemon/package.nix
+++ b/pkgs/by-name/co/cosmic-settings-daemon/package.nix
@@ -13,6 +13,7 @@
   udev,
   libxkbcommon,
   wayland,
+  zstd,
   openssl,
   nixosTests,
   nix-update-script,
@@ -55,6 +56,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     pipewire
     libxkbcommon
     wayland
+    zstd
   ];
 
   dontUseJustBuild = true;
