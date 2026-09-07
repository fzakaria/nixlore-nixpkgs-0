From: "Vladyslav M." <dywedir@gra.red>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] broot: remove stale RUSTONIG_SYSTEM_LIBONIG
Date: Mon, 07 Sep 2026 16:30:41 +0000
Message-ID: <560941.patch.875361ce062a@nixpkgs.nixlore.dev>
In-Reply-To: <560941@nixpkgs.nixlore.dev>
References: <560941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560941/commits/875361ce062ad6e5eed8b79a98c9fbf51b68e784
X-GitHub-Login: dywedir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

onig has not appeared in Cargo.lock for a while, making this
env var a no-op.
---
 pkgs/by-name/br/broot/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/br/broot/package.nix b/pkgs/by-name/br/broot/package.nix
index c0de16fb5ede..9980ebd6db12 100644
--- a/pkgs/by-name/br/broot/package.nix
+++ b/pkgs/by-name/br/broot/package.nix
@@ -37,8 +37,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   buildFeatures = lib.optionals withClipboard [ "clipboard" ];
 
-  env.RUSTONIG_SYSTEM_LIBONIG = true;
-
   postPatch = ''
     # Fill the version stub in the man page. We can't fill the date
     # stub reproducibly.
