From: "Jared Baur" <jaredbaur@fastmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] busybox: pick up musl libc archive from dev output
Date: Fri, 23 Oct 2026 05:04:23 +0000
Message-ID: <577666.patch.3310295dec75@nixpkgs.nixlore.dev>
In-Reply-To: <577666@nixpkgs.nixlore.dev>
References: <577666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577666/commits/3310295dec75b13b64875150b61c663fc0427006
X-GitHub-Login: jmbaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is only relevant when statically linking.
---
 pkgs/os-specific/linux/busybox/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/os-specific/linux/busybox/default.nix b/pkgs/os-specific/linux/busybox/default.nix
index 8e5df9cc7c52..9e5ed8a7c76c 100644
--- a/pkgs/os-specific/linux/busybox/default.nix
+++ b/pkgs/os-specific/linux/busybox/default.nix
@@ -191,7 +191,7 @@ stdenv.mkDerivation (finalAttrs: {
   '';
 
   postConfigure = lib.optionalString (useMusl && stdenv.hostPlatform.libc != "musl") ''
-    makeFlagsArray+=("CC=${stdenv.cc.targetPrefix}cc -isystem ${musl.dev}/include -B${musl}/lib -L${musl}/lib")
+    makeFlagsArray+=("CC=${stdenv.cc.targetPrefix}cc -isystem ${musl.dev}/include -B${musl}/lib -L${musl}/lib -L${musl.dev}/lib")
   '';
 
   makeFlags = [ "SKIP_STRIP=y" ];
