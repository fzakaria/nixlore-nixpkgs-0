From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] libintl: Use gettext-runtime
Date: Tue, 30 Dec 2025 12:42:25 +0000
Message-ID: <475301.patch.43fab5939a44@nixpkgs.nixlore.dev>
In-Reply-To: <475301@nixpkgs.nixlore.dev>
References: <475301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475301/commits/43fab5939a44f7d985921fac32727b31d1d4c85d
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Much lighter.
---
 pkgs/top-level/all-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 4cce505519d7..b376c5e50c4a 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5986,7 +5986,7 @@ with pkgs;
       lib.getBin libiconvReal;
 
   # On non-GNU systems we need GNU Gettext for libintl.
-  libintl = if stdenv.hostPlatform.libc != "glibc" then gettext else null;
+  libintl = if stdenv.hostPlatform.libc != "glibc" then gettext-runtime else null;
 
   libidn2 = callPackage ../development/libraries/libidn2 { };
 
