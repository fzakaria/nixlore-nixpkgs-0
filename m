From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/14] gnet: enable strictDeps and structuredAttrs
Date: Fri, 11 Dec 2026 09:08:36 +0000
Message-ID: <600690.patch.c0770e4d3712@nixpkgs.nixlore.dev>
In-Reply-To: <600690@nixpkgs.nixlore.dev>
References: <600690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600690/commits/c0770e4d3712a092be419018eef7f30f7bce5967
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gn/gnet/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/gn/gnet/package.nix b/pkgs/by-name/gn/gnet/package.nix
index 55eba24e975a..941cc77e3b8b 100644
--- a/pkgs/by-name/gn/gnet/package.nix
+++ b/pkgs/by-name/gn/gnet/package.nix
@@ -21,14 +21,17 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-B2H8s1JWNrvVR8qn6UFfAaCXQd0zEpNaLUPET99Ex7M=";
   };
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [
     pkg-config
     autoconf
     automake
+    libtool
   ];
   buildInputs = [
     glib
-    libtool
   ];
 
   preConfigure = "./autogen.sh";
