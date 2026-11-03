From: "whispers" <whispersofthedawn@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] cosmic-edit: use system zstd
Date: Tue, 03 Nov 2026 01:08:17 +0000
Message-ID: <582500.patch.0d211cb9d267@nixpkgs.nixlore.dev>
In-Reply-To: <582500@nixpkgs.nixlore.dev>
References: <582500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582500/commits/0d211cb9d26794550fb673c083aedf2fa168c231
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

we now force rust packages/anything using the cargo setup hook to use
our system versions of some common libraries, including zstd. this fixes
the build on current staging-next.

https://hydra.nixos.org/build/351789571
---
 pkgs/by-name/co/cosmic-edit/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/co/cosmic-edit/package.nix b/pkgs/by-name/co/cosmic-edit/package.nix
index 3b792cb7d68f..d3e47b2c915c 100644
--- a/pkgs/by-name/co/cosmic-edit/package.nix
+++ b/pkgs/by-name/co/cosmic-edit/package.nix
@@ -11,6 +11,7 @@
   fontconfig,
   freetype,
   oniguruma,
+  zstd,
   nixosTests,
   nix-update-script,
 }:
@@ -53,6 +54,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     fontconfig
     freetype
     oniguruma
+    zstd
   ];
 
   dontUseJustBuild = true;
