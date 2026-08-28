From: "whispers" <whispersofthedawn@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] curv: drop ilmbase dependency for darwin
Date: Fri, 28 Aug 2026 18:01:25 +0000
Message-ID: <557460.patch.5632cf764db8@nixpkgs.nixlore.dev>
In-Reply-To: <557460@nixpkgs.nixlore.dev>
References: <557460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557460/commits/5632cf764db81a455b4e59df2e0a992591c3055e
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

darwin was already marked broken. if someone wants to fix it, they can
work around this dependency.
---
 pkgs/by-name/cu/curv/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/cu/curv/package.nix b/pkgs/by-name/cu/curv/package.nix
index 3e3873fd261b..fd626bfafbe3 100644
--- a/pkgs/by-name/cu/curv/package.nix
+++ b/pkgs/by-name/cu/curv/package.nix
@@ -20,7 +20,6 @@
   libxext,
   libxcursor,
   libx11,
-  ilmbase,
   llvmPackages,
   unstableGitUpdater,
 }:
@@ -61,7 +60,6 @@ stdenv.mkDerivation {
     libxrandr
   ]
   ++ lib.optionals stdenv.hostPlatform.isDarwin [
-    ilmbase
     llvmPackages.openmp
   ];
 
