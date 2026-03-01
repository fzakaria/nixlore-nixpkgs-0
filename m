From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] deutex: fix PNG support
Date: Sun, 01 Mar 2026 23:15:46 +0000
Message-ID: <495641.patch.0b57620cf7c5@nixpkgs.nixlore.dev>
In-Reply-To: <495641@nixpkgs.nixlore.dev>
References: <495641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495641/commits/0b57620cf7c596f3f54bfc9fda71c576b14126c1
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
$ ldd ./result/bin/deutex
	linux-vdso.so.1 (0x00007f9d03038000)
	libc.so.6 => /nix/store/l0l2ll1lmylczj1ihqn351af2kyp5x19-glibc-2.42-51/lib/libc.so.6 (0x00007f9d02c00000)
	/nix/store/l0l2ll1lmylczj1ihqn351af2kyp5x19-glibc-2.42-51/lib/ld-linux-x86-64.so.2 => /nix/store/wb6rhpznjfczwlwx23zmdrrw74bayxw4-glibc-2.42-47/lib64/ld-linux-x86-64.so.2 (0x00007f9d0303a000)
```

`deutex` was built without PNG support due to a typo.

Now it has proper PNG support:

```
$ ldd ./result/bin/deutex
	linux-vdso.so.1 (0x00007fe7638f9000)
	libpng16.so.16 => /nix/store/bm62iznvisqil197w8g9kmivra2fv7iv-libpng-apng-1.6.55/lib/libpng16.so.16 (0x00007fe763885000)
	libc.so.6 => /nix/store/l0l2ll1lmylczj1ihqn351af2kyp5x19-glibc-2.42-51/lib/libc.so.6 (0x00007fe763600000)
	libz.so.1 => /nix/store/vl8jkqpr0l3fac3cxiy4nwc5paiww1lv-zlib-1.3.1/lib/libz.so.1 (0x00007fe763867000)
	libm.so.6 => /nix/store/l0l2ll1lmylczj1ihqn351af2kyp5x19-glibc-2.42-51/lib/libm.so.6 (0x00007fe763508000)
	/nix/store/l0l2ll1lmylczj1ihqn351af2kyp5x19-glibc-2.42-51/lib/ld-linux-x86-64.so.2 => /nix/store/wb6rhpznjfczwlwx23zmdrrw74bayxw4-glibc-2.42-47/lib64/ld-linux-x86-64.so.2 (0x00007fe7638fb000)
```

(cherry picked from commit 6b49ec3c64c63c2996b7ab364fc0722d98f6755c)
---
 pkgs/by-name/de/deutex/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/de/deutex/package.nix b/pkgs/by-name/de/deutex/package.nix
index 339d1ec1eaaa..fe9ca10b1028 100644
--- a/pkgs/by-name/de/deutex/package.nix
+++ b/pkgs/by-name/de/deutex/package.nix
@@ -23,7 +23,7 @@ stdenv.mkDerivation (finalAttrs: {
     pkg-config
   ];
 
-  buildInput = [
+  buildInputs = [
     libpng
   ];
 
