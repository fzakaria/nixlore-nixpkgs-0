From: "aleksana" <me@aleksana.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] links2: remove directfb option
Date: Sat, 06 Dec 2025 15:35:41 +0000
Message-ID: <468452.patch.a9d4b5ebcfde@nixpkgs.nixlore.dev>
In-Reply-To: <468452@nixpkgs.nixlore.dev>
References: <468452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468452/commits/a9d4b5ebcfde846a9a83af615d286837ba0e94a9
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/links2/package.nix | 10 +++-------
 1 file changed, 3 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/li/links2/package.nix b/pkgs/by-name/li/links2/package.nix
index 4d9e4d4628b0..f1d10555b87c 100644
--- a/pkgs/by-name/li/links2/package.nix
+++ b/pkgs/by-name/li/links2/package.nix
@@ -15,8 +15,6 @@
   zlib,
   xz, # Transfer encodings
   enableFB ? (!stdenv.hostPlatform.isDarwin),
-  enableDirectFB ? false,
-  directfb,
   enableX11 ? (!stdenv.hostPlatform.isDarwin),
   libX11,
   libXt,
@@ -49,8 +47,7 @@ stdenv.mkDerivation (finalAttrs: {
     libX11
     libXau
     libXt
-  ]
-  ++ lib.optionals enableDirectFB [ directfb ];
+  ];
 
   nativeBuildInputs = [
     pkg-config
@@ -60,10 +57,9 @@ stdenv.mkDerivation (finalAttrs: {
   configureFlags = [
     "--with-ssl"
   ]
-  ++ lib.optional (enableX11 || enableFB || enableDirectFB) "--enable-graphics"
+  ++ lib.optional (enableX11 || enableFB) "--enable-graphics"
   ++ lib.optional enableX11 "--with-x"
-  ++ lib.optional enableFB "--with-fb"
-  ++ lib.optional enableDirectFB "--with-directfb";
+  ++ lib.optional enableFB "--with-fb";
 
   env = lib.optionalAttrs stdenv.cc.isClang {
     NIX_CFLAGS_COMPILE = "-Wno-error=implicit-int";
