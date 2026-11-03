From: "whispers" <whispersofthedawn@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] cosmic-term: use system zstd
Date: Tue, 03 Nov 2026 01:08:16 +0000
Message-ID: <582500.patch.b0f4a13b4947@nixpkgs.nixlore.dev>
In-Reply-To: <582500@nixpkgs.nixlore.dev>
References: <582500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582500/commits/b0f4a13b4947602dacef77dacab2fdfcd5fea436
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

we now force rust packages/anything using the cargo setup hook to use
our system versions of some common libraries, including zstd. this fixes
the build on current staging-next.

https://hydra.nixos.org/build/351789649
---
 pkgs/by-name/co/cosmic-term/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/co/cosmic-term/package.nix b/pkgs/by-name/co/cosmic-term/package.nix
index 420e40e6561f..ae2b21ece7ab 100644
--- a/pkgs/by-name/co/cosmic-term/package.nix
+++ b/pkgs/by-name/co/cosmic-term/package.nix
@@ -9,6 +9,7 @@
   fontconfig,
   freetype,
   libinput,
+  zstd,
   nix-update-script,
   nixosTests,
 }:
@@ -42,6 +43,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     fontconfig
     freetype
     libinput
+    zstd
   ];
 
   dontUseJustBuild = true;
