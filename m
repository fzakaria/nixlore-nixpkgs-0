From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rxvt-unicode: fix themed cursors on Linux
Date: Sat, 14 Nov 2026 12:56:54 +0000
Message-ID: <587689.rc4573577198@nixpkgs.nixlore.dev>
In-Reply-To: <587689.rc4572933657@nixpkgs.nixlore.dev>
References: <587689@nixpkgs.nixlore.dev> <587689.rc4572933657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587689#discussion_r4573577198
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/rx/rxvt-unicode-unwrapped/package.nix b/pkgs/by-name/rx/rxvt-unicode-unwrapped/package.nix
> @@ -163,6 +164,15 @@ stdenv.mkDerivation {
>      cp -r ${desktopItem}/share/applications/ $out/share/
>    '';
>  
> +  postFixup = lib.optionalString stdenv.hostPlatform.isLinux ''

You can just fix it in a more general way and it's not more difficult. Just try this:
```diff
diff --git a/pkgs/by-name/rx/rxvt-unicode/package.nix b/pkgs/by-name/rx/rxvt-unicode/package.nix
index a05561ad975a..8fb2360aaf59 100644
--- a/pkgs/by-name/rx/rxvt-unicode/package.nix
+++ b/pkgs/by-name/rx/rxvt-unicode/package.nix
@@ -5,6 +5,7 @@
   rxvt-unicode-unwrapped,
   rxvt-unicode-plugins,
   perlPackages,
+  libxcursor,
   nixosTests,
   configure ?
     { availablePlugins, ... }:
@@ -52,11 +53,15 @@ let
       nativeBuildInputs = [ makeWrapper ];
 
       postBuild = ''
+        # Xlib dlopens libXcursor for themed cursors, but cannot find it without
+        # an explicit runtime dependency. Both standalone and daemon mode need it.
         wrapProgram $out/bin/urxvt \
           --prefix PERL5LIB : "${perlPackages.makePerlPath perlDeps}" \
+          --prefix LD_LIBRARY_PATH : "${lib.makeLibraryPath [ libxcursor ]}" \
           --suffix-each URXVT_PERL_LIB ':' "$out/lib/urxvt/perl"
         wrapProgram $out/bin/urxvtd \
           --prefix PERL5LIB : "${perlPackages.makePerlPath perlDeps}" \
+          --prefix LD_LIBRARY_PATH : "${lib.makeLibraryPath [ libxcursor ]}" \
           --suffix-each URXVT_PERL_LIB ':' "$out/lib/urxvt/perl"
       '';
 
```
