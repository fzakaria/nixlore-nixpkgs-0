From: "Daniel Schaefer" <dhs@frame.work>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libfprint: libfprint-1.94.10 -> libfprint-1.94.100
Date: Tue, 04 Aug 2026 00:01:28 +0000
Message-ID: <548976.patch.b915f619f63f@nixpkgs.nixlore.dev>
In-Reply-To: <548976@nixpkgs.nixlore.dev>
References: <548976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548976/commits/b915f619f63f7826778de5a34be2c5f53bfc42e7
X-GitHub-Login: JohnAZoidberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://gitlab.freedesktop.org/libfprint/libfprint/-/releases/v1.94.100

Signed-off-by: Daniel Schaefer <dhs@frame.work>
---
 pkgs/by-name/li/libfprint/package.nix | 33 ++-------------------------
 1 file changed, 2 insertions(+), 31 deletions(-)

diff --git a/pkgs/by-name/li/libfprint/package.nix b/pkgs/by-name/li/libfprint/package.nix
index edfc4aa8ea74..ea1a79b01ca2 100644
--- a/pkgs/by-name/li/libfprint/package.nix
+++ b/pkgs/by-name/li/libfprint/package.nix
@@ -22,7 +22,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "libfprint";
-  version = "1.94.10";
+  version = "1.94.100";
   outputs = [
     "out"
     "devdoc"
@@ -33,38 +33,9 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "libfprint";
     repo = "libfprint";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-aNBUIKY3PP5A07UNg3N0qq+2cwb6Fk67oKQcXgr2G/4=";
+    hash = "sha256-JwD8U6CjVH+huvVFIxRWRrsWbLOEeqOd1lCMdWgPtrA=";
   };
 
-  patches = [
-    # New hardware support since 1.94.10, just new USB Product IDs
-    (fetchpatch {
-      name = "realtek-3274-9003.patch";
-      url = "https://gitlab.freedesktop.org/libfprint/libfprint/-/commit/a25f71cf97820c51edc4c32f84686fcdc608d9d1.patch";
-      sha256 = "sha256-T9rvT53Ij+5gtiVOp+xfzQwiVkyF0m6lZAUCXWmaugg=";
-    })
-    (fetchpatch {
-      name = "elan-0c58.patch";
-      url = "https://gitlab.freedesktop.org/libfprint/libfprint/-/commit/4610f2285e6373c2fe4ead0dff4ebf8dabe4e532.patch";
-      sha256 = "sha256-VR96V+7FvSa8sE6JpcCx/slZ0MaK9HLuNuAay2P9C6M=";
-    })
-    (fetchpatch {
-      name = "elan-04F3-0C9C.patch";
-      url = "https://gitlab.freedesktop.org/libfprint/libfprint/-/commit/2bdc2b7ca6d8bedc675054934fbc8f8b6a21deac.patch";
-      sha256 = "sha256-LFMip9Mq55uDRgHkW+XeI+j0mILOb7DIHscHjyKe4yE=";
-    })
-    (fetchpatch {
-      name = "focal-077a-079a.patch";
-      url = "https://gitlab.freedesktop.org/libfprint/libfprint/-/commit/2c7842c905147a2d127c1b168b2e9d432b8c91a4.patch";
-      sha256 = "sha256-PuISGITn0/6AWY0WVUfViZtdcQFh+0s+4OLIszqdLUs=";
-    })
-    (fetchpatch {
-      name = "focal-a97a.patch";
-      url = "https://gitlab.freedesktop.org/libfprint/libfprint/-/commit/0dc384b90ed8cd78b3e8d7c0d30a953bd088b98c.patch";
-      sha256 = "sha256-X/wl4MpxfQ7sLlFTkkiDQGyRFQ6lC9pdcy3XPrSeOZw=";
-    })
-  ];
-
   postPatch = ''
     patchShebangs \
       tests/test-runner.sh \
