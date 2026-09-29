From: "Gavin John" <gavinnjohn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gcc: skip libc-ldflags-before if it doesn't exist
Date: Tue, 29 Sep 2026 03:44:16 +0000
Message-ID: <568104.patch.325485ffb645@nixpkgs.nixlore.dev>
In-Reply-To: <568104@nixpkgs.nixlore.dev>
References: <568104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568104/commits/325485ffb64547066f15a64928167fc2fe250b69
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 9716f93230eefbceb2512cd6a2f435bde28e1efe)
---
 pkgs/development/compilers/gcc/common/builder.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/gcc/common/builder.nix b/pkgs/development/compilers/gcc/common/builder.nix
index e1e8a96ea8a3..2960b340140a 100644
--- a/pkgs/development/compilers/gcc/common/builder.nix
+++ b/pkgs/development/compilers/gcc/common/builder.nix
@@ -57,7 +57,10 @@ originalAttrs:
               if [[ -e "''${!curBintools}/nix-support/orig-libc" ]]; then
                   # Figure out what extra flags when linking to pass to the gcc
                   # compilers being generated to make sure that they use our libc.
-                  extraLDFlags=($(< "''${!curBintools}/nix-support/libc-ldflags") $(< "''${!curBintools}/nix-support/libc-ldflags-before" || true))
+                  extraLDFlags=($(< "''${!curBintools}/nix-support/libc-ldflags"))
+                  if [[ -e "''${!curBintools}/nix-support/libc-ldflags-before" ]]; then
+                      extraLDFlags+=($(< "''${!curBintools}/nix-support/libc-ldflags-before"))
+                  fi
                   if [ -e ''${!curBintools}/nix-support/ld-set-dynamic-linker ]; then
                       extraLDFlags=-dynamic-linker=$(< ''${!curBintools}/nix-support/dynamic-linker)
                   fi
