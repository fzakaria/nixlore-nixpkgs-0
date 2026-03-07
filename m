From: "Alex James" <git@alextjam.es>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] fio: limit libnbd to Linux
Date: Sat, 07 Mar 2026 04:52:23 +0000
Message-ID: <497450.patch.2b306e544a5c@nixpkgs.nixlore.dev>
In-Reply-To: <497450@nixpkgs.nixlore.dev>
References: <497450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497450/commits/2b306e544a5ceb234561a276dedd46f6c5826b2d
X-GitHub-Login: al3xtjames
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

libnbd only lists Linux as a supported platform, so only add it to
buildInputs for Linux.
---
 pkgs/by-name/fi/fio/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/fi/fio/package.nix b/pkgs/by-name/fi/fio/package.nix
index 7ce40f35ccb2..0f976196876f 100644
--- a/pkgs/by-name/fi/fio/package.nix
+++ b/pkgs/by-name/fi/fio/package.nix
@@ -10,7 +10,7 @@
   zlib,
   withGnuplot ? false,
   gnuplot,
-  withLibnbd ? true,
+  withLibnbd ? stdenv.hostPlatform.isLinux,
   libnbd,
 }:
 
