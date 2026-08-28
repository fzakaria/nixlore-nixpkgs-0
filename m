From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 58/82] hexcurse: fix build w/ glibc-2.44
Date: Fri, 28 Aug 2026 17:11:40 +0000
Message-ID: <557451.patch.ceec2dc3b915@nixpkgs.nixlore.dev>
In-Reply-To: <557451@nixpkgs.nixlore.dev>
References: <557451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557451/commits/ceec2dc3b9154c655bbf0d204b36bc8be7db67ad
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failing Hydra build: https://hydra.nixos.org/build/344158921
---
 pkgs/by-name/he/hexcurse/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/he/hexcurse/package.nix b/pkgs/by-name/he/hexcurse/package.nix
index b8863337e7bf..7c72389a47e2 100644
--- a/pkgs/by-name/he/hexcurse/package.nix
+++ b/pkgs/by-name/he/hexcurse/package.nix
@@ -21,6 +21,7 @@ stdenv.mkDerivation (finalAttrs: {
   env.NIX_CFLAGS_COMPILE = toString [
     "-Wno-error=stringop-overflow"
     "-Wno-error=stringop-truncation"
+    "-Wno-error=discarded-qualifiers"
   ];
   patches = [
     # gcc7 compat
