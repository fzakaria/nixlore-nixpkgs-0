From: "Chad Jablonski" <chad@jablonski.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libepoxy: include egl in cflags for pkg-config based builds
Date: Fri, 19 Dec 2025 15:58:54 +0000
Message-ID: <472431.patch.69abe8e59715@nixpkgs.nixlore.dev>
In-Reply-To: <472431@nixpkgs.nixlore.dev>
References: <472431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472431/commits/69abe8e597157ed9f69a0d705991345ddb9045ae
X-GitHub-Login: cjab
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Build systems that depend on pkg-config for cflags fail to find egl headers.
The example I ran into is building qemu in a dev shell environment. This
seems to be caused by nixpkgs patching the behavior of pkg-config so that it
does not include private dependencies in the cflags output unless it's a
static build. I also see examples of this fix in telepathy-glib, ubports-click,
libgweather, and cairo.
---
 pkgs/by-name/li/libepoxy/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/li/libepoxy/package.nix b/pkgs/by-name/li/libepoxy/package.nix
index ba41e23ae2f1..f09cb9de62dd 100644
--- a/pkgs/by-name/li/libepoxy/package.nix
+++ b/pkgs/by-name/li/libepoxy/package.nix
@@ -75,6 +75,13 @@ stdenv.mkDerivation (finalAttrs: {
 
   doCheck = true;
 
+  # Headers depend on EGL but it is Requires.private which is not output as
+  # cflags using nixpkgs patched version of pkg-config.
+  postInstall = lib.optionalString (x11Support && !stdenv.hostPlatform.isDarwin) ''
+    substituteInPlace $out/lib/pkgconfig/epoxy.pc \
+      --replace-fail 'Requires.private:' 'Requires:'
+  '';
+
   passthru.tests = {
     pkg-config = testers.hasPkgConfigModules {
       package = finalAttrs.finalPackage;
