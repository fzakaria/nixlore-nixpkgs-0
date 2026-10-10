From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cosmopolitan: fix build
Date: Sat, 10 Oct 2026 07:41:39 +0000
Message-ID: <572373.patch.47a02b048e62@nixpkgs.nixlore.dev>
In-Reply-To: <572373@nixpkgs.nixlore.dev>
References: <572373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572373/commits/47a02b048e62b6b1e6bfbbb469a3a9fede2430e4
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/cosmopolitan/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/co/cosmopolitan/package.nix b/pkgs/by-name/co/cosmopolitan/package.nix
index cd72590a18e3..6c68a1500736 100644
--- a/pkgs/by-name/co/cosmopolitan/package.nix
+++ b/pkgs/by-name/co/cosmopolitan/package.nix
@@ -80,6 +80,8 @@ stdenv.mkDerivation (finalAttrs: {
         "test/libc/calls/cachestat_test.c"
         "test/libc/calls/getprogramexecutablename_test.c"
         "test/libc/proc/posix_spawn_test.c"
+        # asserts st_blocks of a sparse file, which depends on the builder's filesystem
+        "test/tool/net/lunix_test.lua"
       ];
     in
     lib.concatStringsSep ";\n" (map (t: "rm -v ${t}") failingTests);
