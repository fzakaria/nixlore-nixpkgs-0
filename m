From: "Skye Soss" <skye@soss.website>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] foundationdb: use ld.bfd over ld.gold on Linux
Date: Wed, 02 Dec 2026 03:41:10 +0000
Message-ID: <596401.patch.98a997317be1@nixpkgs.nixlore.dev>
In-Reply-To: <596401@nixpkgs.nixlore.dev>
References: <596401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596401/commits/98a997317be1065d64967b3f3ab37e0bb7545557
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fo/foundationdb/package.nix | 8 --------
 1 file changed, 8 deletions(-)

diff --git a/pkgs/by-name/fo/foundationdb/package.nix b/pkgs/by-name/fo/foundationdb/package.nix
index c5d5b44a55b2..65a2b8929c5a 100644
--- a/pkgs/by-name/fo/foundationdb/package.nix
+++ b/pkgs/by-name/fo/foundationdb/package.nix
@@ -138,14 +138,6 @@ stdenv.mkDerivation rec {
     # binaries for all users and the cache.
     "-DUSE_LTO=ON"
   ]
-  ++ lib.optionals stdenv.hostPlatform.isLinux [
-    # Gold helps alleviate the link time, especially when LTO is enabled. But
-    # even then, it still takes a majority of the time. Gold is a binutils/ELF
-    # linker: on Darwin FDB would pass "-fuse-ld=gold -Wl,--disable-new-dtags",
-    # neither of which the system linker (ld64) understands, so leave USE_LD at
-    # its default (the system linker) there.
-    "-DUSE_LD=GOLD"
-  ]
   ++ [
     # FIXME: why can't openssl be found automatically?
     "-DOPENSSL_USE_STATIC_LIBS=FALSE"
