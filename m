From: "Markus Kowalewski" <markus.kowalewski@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] pmix: define lib/include locations for munge separately
Date: Wed, 22 Apr 2026 19:03:45 +0000
Message-ID: <512486.patch.7a5500a584f6@nixpkgs.nixlore.dev>
In-Reply-To: <512486@nixpkgs.nixlore.dev>
References: <512486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512486/commits/7a5500a584f6b78e2ad954996b2c002a52f7b8da
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

need in order to work with munge's split output
---
 pkgs/by-name/pm/pmix/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/pm/pmix/package.nix b/pkgs/by-name/pm/pmix/package.nix
index 476ff708edc0..2e3b89a42735 100644
--- a/pkgs/by-name/pm/pmix/package.nix
+++ b/pkgs/by-name/pm/pmix/package.nix
@@ -61,7 +61,8 @@ stdenv.mkDerivation (finalAttrs: {
   configureFlags = [
     "--with-libevent=${lib.getDev libevent}"
     "--with-libevent-libdir=${lib.getLib libevent}/lib"
-    "--with-munge=${munge}"
+    "--with-munge=${lib.getDev munge}"
+    "--with-munge-libdir=${lib.getLib munge}/lib"
     "--with-hwloc=${lib.getDev hwloc}"
     "--with-hwloc-libdir=${lib.getLib hwloc}/lib"
   ];
