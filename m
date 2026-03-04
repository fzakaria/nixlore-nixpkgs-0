From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libzip: enable bzip/lzma/zstd compression by default
Date: Wed, 04 Mar 2026 06:39:43 +0000
Message-ID: <496496.patch.aeddad8ac181@nixpkgs.nixlore.dev>
In-Reply-To: <496496@nixpkgs.nixlore.dev>
References: <496496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496496/commits/aeddad8ac18170a81c6c07b9bdb0b42120a4f44a
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These are emabled upstream by default, a part of ZIP spec:
  https://en.wikipedia.org/wiki/ZIP_(file_format)#Compression_methods
And don't increase closure size much in practice:
  https://github.com/NixOS/nixpkgs/issues/496396#issuecomment-3995616523

Closes: https://github.com/NixOS/nixpkgs/issues/496396
---
 pkgs/by-name/li/libzip/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/libzip/package.nix b/pkgs/by-name/li/libzip/package.nix
index b54663c94cc4..daaa09933718 100644
--- a/pkgs/by-name/li/libzip/package.nix
+++ b/pkgs/by-name/li/libzip/package.nix
@@ -6,13 +6,13 @@
   perl,
   zlib,
   groff,
-  withBzip2 ? false,
+  withBzip2 ? true,
   bzip2,
-  withLZMA ? false,
+  withLZMA ? true,
   xz,
   withOpenssl ? false,
   openssl,
-  withZstd ? false,
+  withZstd ? true,
   zstd,
   testers,
 }:
