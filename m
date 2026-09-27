From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/12] Revert "libintl: Use gettext-runtime"
Date: Sun, 27 Sep 2026 13:11:15 +0000
Message-ID: <567488.patch.5dd14f80e968@nixpkgs.nixlore.dev>
In-Reply-To: <567488@nixpkgs.nixlore.dev>
References: <567488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567488/commits/5dd14f80e968e99b7edfb7980aa68c40616b1bf8
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 9178b6607e0f22c7a1b41b90faf32e09fa03f54d.
---
 pkgs/top-level/all-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 47d68225d826..aac90a6af2ef 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5991,7 +5991,7 @@ with pkgs;
       lib.getBin libiconvReal;
 
   # On non-GNU systems we need GNU Gettext for libintl.
-  libintl = if stdenv.hostPlatform.libc != "glibc" then gettext-runtime else null;
+  libintl = if stdenv.hostPlatform.libc != "glibc" then gettext else null;
 
   libidn2 = callPackage ../development/libraries/libidn2 { };
 
