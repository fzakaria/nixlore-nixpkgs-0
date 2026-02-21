From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] iproute2: 6.18.0 -> 6.19.0
Date: Sat, 21 Feb 2026 06:52:36 +0000
Message-ID: <492683.patch.f0c32605134b@nixpkgs.nixlore.dev>
In-Reply-To: <492683@nixpkgs.nixlore.dev>
References: <492683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492683/commits/f0c32605134b53a440efca368424429e2c2ead5f
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes: https://lore.kernel.org/netdev/20260221081009.45f00ca8@phoenix.local/
---
 pkgs/by-name/ip/iproute2/package.nix | 13 +++++++++++--
 1 file changed, 11 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ip/iproute2/package.nix b/pkgs/by-name/ip/iproute2/package.nix
index 700f0b087c3d..7e3816d0dc82 100644
--- a/pkgs/by-name/ip/iproute2/package.nix
+++ b/pkgs/by-name/ip/iproute2/package.nix
@@ -18,13 +18,22 @@
 
 stdenv.mkDerivation rec {
   pname = "iproute2";
-  version = "6.18.0";
+  version = "6.19.0";
 
   src = fetchurl {
     url = "mirror://kernel/linux/utils/net/${pname}/${pname}-${version}.tar.xz";
-    hash = "sha256-a6Ug4ZdeTFDckx7q6R6jfBmLihc3RIhfiJW4QyX51FY=";
+    hash = "sha256-kzIhPTVIC2RwhqcMMC3oVo3oNFWph3TTXeIWxM4ZEAY=";
   };
 
+  patches = [
+    # musl build fix: https://lore.kernel.org/netdev/20260223223435.289652-1-slyich@gmail.com/T/#u
+    (fetchurl {
+      name = "musl.patch";
+      url = "https://lore.kernel.org/netdev/20260223223435.289652-1-slyich@gmail.com/raw";
+      hash = "sha256-H45PUilF1D+1DxgtxSRBCgH4RQ7+APBfIW4QE9v6gUE=";
+    })
+  ];
+
   postPatch = ''
     substituteInPlace Makefile \
       --replace "CC := gcc" "CC ?= $CC"
