From: "Aliaksandr" <grubian2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] stdenv: linux: inherit libxcrypt at xgcc/stage2
Date: Thu, 14 May 2026 00:40:43 +0000
Message-ID: <519965.patch.1d37095ba040@nixpkgs.nixlore.dev>
In-Reply-To: <519965@nixpkgs.nixlore.dev>
References: <519965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519965/commits/1d37095ba040f5f6a0cad5b4f9356a55824d394a
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

libxcrypt was built twice (xgcc and stage2). Adding it to the inherit list
at xgcc and stage2 chains it through: stage1 produces the single build,
xgcc/stage2/stage3 inherit. Total bootstrap-stage builds: 2 -> 1.

libxcrypt is build-time-only — it is needed at build time by tools that
support libcrypt-style password hashing, but its `out` is not in the final
stdenv runtime closure (glibc no longer depends on libxcrypt at runtime;
applications that need it link directly).

Safe with respect to the `disallowedRequisites` check on the final
stdenv-linux.
---
 pkgs/stdenv/linux/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/stdenv/linux/default.nix b/pkgs/stdenv/linux/default.nix
index 80802992360d..34fdac07cff5 100644
--- a/pkgs/stdenv/linux/default.nix
+++ b/pkgs/stdenv/linux/default.nix
@@ -344,6 +344,7 @@ in
           perl
           patchelf
           nukeReferences
+          libxcrypt
           ;
         ${localSystem.libc} = prevStage.${localSystem.libc};
         gmp = super.gmp.override { cxx = false; };
@@ -460,6 +461,7 @@ in
           which
           nukeReferences
           autoconf269
+          libxcrypt
           ;
 
         # Avoids infinite recursion, as this is in the build-time dependencies of libc.
