From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] rtmpdump, tinyalsa, libnice: adopt and fix packaging issues
Date: Fri, 14 Aug 2026 14:04:46 +0000
Message-ID: <551819.rc3784361588@nixpkgs.nixlore.dev>
In-Reply-To: <551819.patch.ebdf6ac4571e@nixpkgs.nixlore.dev>
References: <551819@nixpkgs.nixlore.dev> <551819.patch.ebdf6ac4571e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551819#discussion_r3784361588
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libnice/package.nix b/pkgs/by-name/li/libnice/package.nix
> @@ -76,16 +84,25 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> -  mesonFlags = [
> -    "-Dgtk_doc=${if (stdenv.buildPlatform == stdenv.hostPlatform) then "enabled" else "disabled"}"
> -    "-Dintrospection=${if (stdenv.buildPlatform == stdenv.hostPlatform) then "enabled" else "disabled"}"
> -    "-Dexamples=disabled" # requires many dependencies and probably not useful for our users
> -  ];
> +  mesonFlags = lib.mapAttrsToList lib.mesonEnable {
> +    gtk_doc = enableDocumentation;
> +    introspection = (stdenv.buildPlatform == stdenv.hostPlatform);

A simple platform equality isn't the common check we do for introspection. I admit this is somewhat haunted, but *usually* we do something like:
```diff
diff --git a/pkgs/by-name/li/libnice/package.nix b/pkgs/by-name/li/libnice/package.nix
index 9091815c8b36..0f3d6fa7377c 100644
--- a/pkgs/by-name/li/libnice/package.nix
+++ b/pkgs/by-name/li/libnice/package.nix
@@ -13,6 +13,10 @@
   gst_all_1,
   gnutls,
   enableDocumentation ? stdenv.buildPlatform == stdenv.hostPlatform,
+  withIntrospection ?
+    lib.meta.availableOn stdenv.hostPlatform gobject-introspection
+    && stdenv.hostPlatform.emulatorAvailable buildPackages,
+  buildPackages,
   gtk-doc,
   docbook_xsl,
   docbook_xml_dtd_412,
@@ -63,6 +67,8 @@ stdenv.mkDerivation (finalAttrs: {
     meson
     ninja
     pkg-config
+  ]
+  ++ lib.optionals withIntrospection [
     gobject-introspection
   ]
   ++ lib.optionals enableDocumentation [
@@ -86,7 +92,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   mesonFlags = lib.mapAttrsToList lib.mesonEnable {
     gtk_doc = enableDocumentation;
-    introspection = (stdenv.buildPlatform == stdenv.hostPlatform);
+    introspection = withIntrospection;
 
     # requires many dependencies and probably not useful for our users
     examples = false;

```
I understand you are here trying to do things the "proper" way. This'll enable introspection e.g. for `pkgsi686Linux.libnice`.

Features on i686 with this patch
```
libnice 0.1.23

  User defined options
    auto_features: enabled
    bindir       : /nix/store/a3cii9k3v7xjxpxr6nmaxylkrbiw4nxh-libnice-0.1.23-bin/bin
    buildtype    : plain
    examples     : disabled
    glib_debug   : disabled
    gstreamer    : enabled
    gtk_doc      : enabled
    includedir   : /nix/store/n5bc6564n1rn3wid1fwfp0m11yxfd3am-libnice-0.1.23-dev/include
    infodir      : /nix/store/a3cii9k3v7xjxpxr6nmaxylkrbiw4nxh-libnice-0.1.23-bin/share/info
    introspection: enabled
    libdir       : /nix/store/215swxc6isqhkj94ds9pz1zkm18dpx64-libnice-0.1.23/lib
    libexecdir   : /nix/store/215swxc6isqhkj94ds9pz1zkm18dpx64-libnice-0.1.23/libexec
    localedir    : /nix/store/215swxc6isqhkj94ds9pz1zkm18dpx64-libnice-0.1.23/share/locale
    mandir       : /nix/store/a3cii9k3v7xjxpxr6nmaxylkrbiw4nxh-libnice-0.1.23-bin/share/man
    prefix       : /nix/store/215swxc6isqhkj94ds9pz1zkm18dpx64-libnice-0.1.23
    sbindir      : /nix/store/a3cii9k3v7xjxpxr6nmaxylkrbiw4nxh-libnice-0.1.23-bin/sbin
    tests        : disabled
    wrap_mode    : nodownload
```
Curiously, current master does actually enable introspection even for i686, which (if i am reading the old code right) it shouldn't. But who cares, this is arguably the more correct way to build introspection. It shouldn't affect non-cross at all.
