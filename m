From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cdogs-sdl: fix build with GCC 16
Date: Sun, 11 Oct 2026 15:20:12 +0000
Message-ID: <572852.patch.eb8bbc65d464@nixpkgs.nixlore.dev>
In-Reply-To: <572852@nixpkgs.nixlore.dev>
References: <572852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572852/commits/eb8bbc65d4649a6058bd3a3acb23ca04ee33061d
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream compiles with -Werror, and GCC 16 reports set-but-unused
variables in src/prep.c and src/prep_equip.c (-Wunused-but-set-variable).

Assisted-by: claude-opus-5-5
---
 pkgs/by-name/cd/cdogs-sdl/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/cd/cdogs-sdl/package.nix b/pkgs/by-name/cd/cdogs-sdl/package.nix
index cd5c07beed9d..b77311f90013 100644
--- a/pkgs/by-name/cd/cdogs-sdl/package.nix
+++ b/pkgs/by-name/cd/cdogs-sdl/package.nix
@@ -35,6 +35,8 @@ stdenv.mkDerivation (finalAttrs: {
   env.NIX_CFLAGS_COMPILE = toString [
     # Needed with GCC 12
     "-Wno-error=stringop-overflow"
+    # Needed with GCC 16
+    "-Wno-error=unused-but-set-variable"
   ];
 
   nativeBuildInputs = [
