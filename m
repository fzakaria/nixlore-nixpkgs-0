From: "quantenzitrone" <quantenzitrone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xvfb: convert build to meson
Date: Tue, 10 Mar 2026 13:41:21 +0000
Message-ID: <491422.r3922496691@nixpkgs.nixlore.dev>
In-Reply-To: <491422@nixpkgs.nixlore.dev>
References: <491422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491422#pullrequestreview-3922496691
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```patch
--- a/pkgs/by-name/xv/xvfb/package.nix
+++ b/pkgs/by-name/xv/xvfb/package.nix
@@ -18,6 +18,7 @@
   libxkbfile,
   libxshmfence,
   mesa-gl-headers,
+  mesa,
   openssl,
   pixman,
   libxcb-util,
@@ -40,8 +41,6 @@ stdenv.mkDerivation (finalAttrs: {
   nativeBuildInputs = [ pkg-config ];

   buildInputs = [
-    dri-pkgconfig-stub
-    libdrm
     libGL
     libx11
     libxau
@@ -62,6 +61,13 @@ stdenv.mkDerivation (finalAttrs: {
     libxcb-wm
     xorgproto
     xtrans
+  ]
+  ++ lib.optionals (!stdenv.hostPlatform.isDarwin) [
+    libdrm
+    dri-pkgconfig-stub
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    mesa
   ];

   configureFlags = [
```

this is needed in order to fix the darwin build
in case you want to add it to this pr
if not thats fine
