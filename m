From: "aquanjsw" <zhdlcc@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rust-jemalloc-sys: fix soname conflict with system-wide jemalloc
Date: Sat, 08 Aug 2026 15:29:59 +0000
Message-ID: <550516.patch.68679f3813d6@nixpkgs.nixlore.dev>
In-Reply-To: <550516@nixpkgs.nixlore.dev>
References: <550516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550516/commits/68679f3813d6858dba97e2a9ca6b74afa9511331
X-GitHub-Login: aquanjsw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fix #550450
---
 pkgs/by-name/ru/rust-jemalloc-sys/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ru/rust-jemalloc-sys/package.nix b/pkgs/by-name/ru/rust-jemalloc-sys/package.nix
index c29332b4b91b..7b13e52e5eed 100644
--- a/pkgs/by-name/ru/rust-jemalloc-sys/package.nix
+++ b/pkgs/by-name/ru/rust-jemalloc-sys/package.nix
@@ -27,7 +27,10 @@ jemalloc.overrideAttrs (oldAttrs: {
       "--with-jemalloc-prefix=_rjem_"
     ];
 
+  dontDisableStatic = true;
+
   setupHook = writeText "setup-hook.sh" ''
-    export JEMALLOC_OVERRIDE="@out@/lib/libjemalloc${stdenv.hostPlatform.extensions.library}"
+    # Use PIC static to prevent soname conflict with system-wide jemalloc
+    export JEMALLOC_OVERRIDE="@out@/lib/libjemalloc_pic${stdenv.hostPlatform.extensions.staticLibrary}"
   '';
 })
