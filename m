From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] swt: Disable -Werror during build
Date: Sat, 22 Nov 2025 20:03:04 +0000
Message-ID: <461645.r3496928109@nixpkgs.nixlore.dev>
In-Reply-To: <461645@nixpkgs.nixlore.dev>
References: <461645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461645#pullrequestreview-3496928109
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

BTW I tested this change on #462254 and I still got the same `Libraries for platform gtk cannot be loaded because of incompatible environment` error.

```diff
diff --git i/pkgs/by-name/sw/swt/package.nix w/pkgs/by-name/sw/swt/package.nix
index 2d349cc61e43..6a7edb8a620a 100644
--- i/pkgs/by-name/sw/swt/package.nix
+++ w/pkgs/by-name/sw/swt/package.nix
@@ -14,7 +14,7 @@ stdenv.mkDerivation (finalAttrs: {
   # NOTE: In case you wish to override, don't override version, override
   # `fullVersion`.
   version = builtins.elemAt (lib.splitString "-" finalAttrs.fullVersion) 1;
-  fullVersion = "S-4.38M3-202511140540";
+  fullVersion = "R-4.36-202505281830";
 
   hardeningDisable = [ "format" ];
 
@@ -23,7 +23,7 @@ stdenv.mkDerivation (finalAttrs: {
     # equal on all linux systems as well as all darwin systems. Even though each
     # of these zip archives themselves contains a different hash.
     x86_64-linux.platform = "gtk-linux-x86_64";
-    x86_64-linux.hash = "sha256-aEpPHn55QuK1kgUaEtDANztCJ2tTPZhK5yo72BojmQw=";
+    x86_64-linux.hash = "sha256-fxfPgjkD0qGrqTYhQ4YfOhJUoTvs9QzMtMGfEOx2aHY=";
     aarch64-linux.platform = "gtk-linux-aarch64";
     aarch64-linux.hash = "sha256-aEpPHn55QuK1kgUaEtDANztCJ2tTPZhK5yo72BojmQw=";
     ppc64le-linux.platform = "gtk-linux-ppc64le";
@@ -93,6 +93,9 @@ stdenv.mkDerivation (finalAttrs: {
   makeFlags = lib.optionals stdenv.hostPlatform.isLinux [ "gtk3" ];
   preBuild = lib.optionalString stdenv.hostPlatform.isLinux ''
     cd library
+    # Disables gdk-pixbuf deprecations turning the build into errors
+    substituteInPlace make_linux.mak \
+      --replace-fail "CFLAGS += -Werror" ""
     mkdir -p ${finalAttrs.OUTPUT_DIR}
   '';
 
diff --git i/pkgs/by-name/tu/tuxguitar/package.nix w/pkgs/by-name/tu/tuxguitar/package.nix
index 0fa30acebf21..5b6e46d0cb99 100644
--- i/pkgs/by-name/tu/tuxguitar/package.nix
+++ w/pkgs/by-name/tu/tuxguitar/package.nix
@@ -248,7 +248,7 @@ stdenv.mkDerivation (finalAttrs: {
       outputHash = finalAttrs.finalPackage.passthru.mavenDepsHashes.${stdenv.hostPlatform.system};
     };
     mavenDepsHashes = {
-      x86_64-linux = "sha256-p0YVx0ZvFaJ9kWu9oIP+uxk4AWzcTAUgBPMsmgounkQ=";
+      x86_64-linux = "sha256-Za7WRJjowVr0pGxwwVQ2gjxOoA2USJpb+Ms3iK8uo9I=";
       aarch64-linux = "sha256-gXSUYNv7BheIgpbY3cXKj+isaMzuS+Gf4cKBzXuOVZw=";
       aarch64-darwin = "sha256-bhLNcpenc6VNrMbzijX7WxaK/8Gi8EAGK6ibH9QKpVI=";
     };
```
