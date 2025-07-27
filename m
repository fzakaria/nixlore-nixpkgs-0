From: "lxl66566" <lxl66566@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xmrig: patch modprobe path
Date: Sun, 27 Jul 2025 05:00:24 +0000
Message-ID: <428770.patch.a2da4cab4b59@nixpkgs.nixlore.dev>
In-Reply-To: <428770@nixpkgs.nixlore.dev>
References: <428770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428770/commits/a2da4cab4b59677d82cb6ba9312e939f6c058c4f
X-GitHub-Login: lxl66566
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: lxl66566 <lxl66566@gmail.com>
---
 pkgs/by-name/xm/xmrig/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/xm/xmrig/package.nix b/pkgs/by-name/xm/xmrig/package.nix
index 0f9fc4a67236..4215d3c3e345 100644
--- a/pkgs/by-name/xm/xmrig/package.nix
+++ b/pkgs/by-name/xm/xmrig/package.nix
@@ -7,6 +7,7 @@
   libmicrohttpd,
   openssl,
   hwloc,
+  kmod,
   donateLevel ? 0,
 }:
 
@@ -29,6 +30,10 @@ stdenv.mkDerivation rec {
     substituteAllInPlace src/donate.h
     substituteInPlace cmake/OpenSSL.cmake \
       --replace "set(OPENSSL_USE_STATIC_LIBS TRUE)" "set(OPENSSL_USE_STATIC_LIBS FALSE)"
+  ''
+  + lib.optionalString stdenv.hostPlatform.isLinux ''
+    substituteInPlace src/hw/msr/Msr_linux.cpp \
+      --replace "/sbin/modprobe" "${kmod}/bin/modprobe"
   '';
 
   nativeBuildInputs = [
