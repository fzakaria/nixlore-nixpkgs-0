From: "whispers" <whispersofthedawn@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] cosmic-initial-setup: use system aws-lc and zstd
Date: Tue, 03 Nov 2026 01:08:20 +0000
Message-ID: <582500.patch.04033a0ee289@nixpkgs.nixlore.dev>
In-Reply-To: <582500@nixpkgs.nixlore.dev>
References: <582500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582500/commits/04033a0ee289a3b58cf785418950b3f4f36abf8c
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

we now force rust packages/anything using the cargo setup hook to use
our system versions of some common libraries, including aws-lc and zstd.
this fixes the build on current staging-next.

https://hydra.nixos.org/build/351789600
---
 pkgs/by-name/co/cosmic-initial-setup/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/co/cosmic-initial-setup/package.nix b/pkgs/by-name/co/cosmic-initial-setup/package.nix
index f00066b96f85..51fd2c7aa98a 100644
--- a/pkgs/by-name/co/cosmic-initial-setup/package.nix
+++ b/pkgs/by-name/co/cosmic-initial-setup/package.nix
@@ -4,11 +4,13 @@
   rustPlatform,
   fetchFromGitHub,
   just,
+  aws-lc,
   killall,
   libcosmicAppHook,
   libinput,
   openssl,
   udev,
+  zstd,
   nixosTests,
   nix-update-script,
 }:
@@ -58,10 +60,12 @@ rustPlatform.buildRustPackage (finalAttrs: {
   ];
 
   buildInputs = [
+    aws-lc
     killall
     libinput
     openssl
     udev
+    zstd
   ];
 
   dontUseJustBuild = true;
