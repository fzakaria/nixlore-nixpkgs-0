From: "Ulysses Zhan" <UlyssesZhan@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] flint: mark as broken on aarch64-linux when withBlas & isStatic
Date: Fri, 19 Sep 2025 04:50:09 +0000
Message-ID: <444217.patch.eb98c631044d@nixpkgs.nixlore.dev>
In-Reply-To: <444217@nixpkgs.nixlore.dev>
References: <444217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444217/commits/eb98c631044da04d78935b50c4655f6b50555e1b
X-GitHub-Login: UlyssesZh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fl/flint/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/fl/flint/package.nix b/pkgs/by-name/fl/flint/package.nix
index 93d0a17f1550..d66da719317a 100644
--- a/pkgs/by-name/fl/flint/package.nix
+++ b/pkgs/by-name/fl/flint/package.nix
@@ -100,5 +100,11 @@ stdenv.mkDerivation (finalAttrs: {
     platforms = lib.platforms.all;
     homepage = "https://www.flintlib.org/";
     downloadPage = "https://www.flintlib.org/downloads.html";
+    # > checking for library containing cblas_dgemm... no
+    broken =
+      withBlas
+      && stdenv.hostPlatform.isStatic
+      && stdenv.hostPlatform.isLinux
+      && stdenv.hostPlatform.isAarch64;
   };
 })
