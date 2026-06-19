From: "Andrey Albershteyn" <aalbersh@kernel.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xfsdump: fix buffer overflow crash
Date: Fri, 19 Jun 2026 15:21:22 +0000
Message-ID: <533325.patch.9e50ad3651f7@nixpkgs.nixlore.dev>
In-Reply-To: <533325@nixpkgs.nixlore.dev>
References: <533325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533325/commits/9e50ad3651f79f4a065e50f02a6e9794aa13b683
X-GitHub-Login: alberand
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The xfsdump uses old style flexible arrays. These arrays are placed
after the header struct, which has last element as a pointer to that
array. Source fortification adds boundary checks while copying to that
pointer. This breaks strcpy() and memcpy() functions which fails at
runtime with buffer overflow message.
---
 pkgs/by-name/xf/xfsdump/package.nix | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/pkgs/by-name/xf/xfsdump/package.nix b/pkgs/by-name/xf/xfsdump/package.nix
index 8fc4c7ee7e32..3c37c4ad4273 100644
--- a/pkgs/by-name/xf/xfsdump/package.nix
+++ b/pkgs/by-name/xf/xfsdump/package.nix
@@ -10,6 +10,7 @@
   libtool,
   libuuid,
   libxfs,
+  fetchpatch,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -33,6 +34,17 @@ stdenv.mkDerivation (finalAttrs: {
     libxfs
     ncurses
   ];
+  # xfsdump doesn't use flexible array. The old dh_name[6] causes buffer
+  # overflow crash while strcpy() in various places.
+  # See:
+  # https://github.com/NixOS/nixpkgs/pull/533325
+  # https://lore.kernel.org/linux-xfs/20260625222337.54449-1-celeste@collar.sh/T/#u
+  patches = [
+    (fetchpatch {
+      url = "https://lore.kernel.org/linux-xfs/20260625222337.54449-1-celeste@collar.sh/raw";
+      sha256 = "sha256-iOxnd9lgdeNQThinzEjMRKN90YLRcGdTuczUFU61Cm8=";
+    })
+  ];
 
   postPatch = ''
     substituteInPlace Makefile \
