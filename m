From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dxvk_1: update GCC 14 compatibility patch
Date: Sun, 16 Nov 2025 01:11:00 +0000
Message-ID: <462102.patch.3029ce65a73c@nixpkgs.nixlore.dev>
In-Reply-To: <462102@nixpkgs.nixlore.dev>
References: <462102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462102/commits/3029ce65a73c42be8f36278d6095a857a29955f9
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes build failures on Darwin and Linux.
---
 pkgs/by-name/dx/dxvk_1/gcc14-compat.patch | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)

diff --git a/pkgs/by-name/dx/dxvk_1/gcc14-compat.patch b/pkgs/by-name/dx/dxvk_1/gcc14-compat.patch
index 917f437fdcc3..ca7bb168b7cf 100644
--- a/pkgs/by-name/dx/dxvk_1/gcc14-compat.patch
+++ b/pkgs/by-name/dx/dxvk_1/gcc14-compat.patch
@@ -12,3 +12,19 @@ index aa028ab575..99f1dc4567 100644
 -#else
 -__CRT_UUID_DECL(ID3D10StateBlock, 0x0803425a,0x57f5,0x4dd6,0x94,0x65,0xa8,0x75,0x70,0x83,0x4a,0x08);
 -#endif
+diff --git a/src/d3d9/d3d9_include.h b/src/d3d9/d3d9_include.h
+index 21dadb942d..ae06b15371 100644
+--- a/src/d3d9/d3d9_include.h
++++ b/src/d3d9/d3d9_include.h
+@@ -80,11 +80,6 @@
+ 
+ // MinGW headers are broken. Who'dve guessed?
+ #ifndef _MSC_VER
+-typedef struct _D3DDEVINFO_RESOURCEMANAGER
+-{
+-  char dummy;
+-} D3DDEVINFO_RESOURCEMANAGER, * LPD3DDEVINFO_RESOURCEMANAGER;
+-
+ #ifndef __WINE__
+ extern "C" WINUSERAPI WINBOOL WINAPI SetProcessDPIAware(VOID);
+ #endif
