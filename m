From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kea: 2.6.3 -> 3.0.0
Date: Sun, 27 Jul 2025 17:21:40 +0000
Message-ID: <428872.rc2234066938@nixpkgs.nixlore.dev>
In-Reply-To: <428872.rc2234055884@nixpkgs.nixlore.dev>
References: <428872@nixpkgs.nixlore.dev> <428872.rc2234055884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428872#discussion_r2234066938
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ke/kea/package.nix b/pkgs/by-name/ke/kea/package.nix
> @@ -4,87 +4,109 @@
> [...]
> +      scripts/grabber.py \
> +      doc/sphinx/*.sh.in
>    '';
>  
>    outputs = [
>      "out"
>      "doc"
> -    "man"

```diff
diff --git a/pkgs/by-name/ke/kea/package.nix b/pkgs/by-name/ke/kea/package.nix
index 95d4cd1b617c..ee75a82682c0 100644
--- a/pkgs/by-name/ke/kea/package.nix
+++ b/pkgs/by-name/ke/kea/package.nix
@@ -49,6 +49,7 @@ stdenv.mkDerivation (finalAttrs: {
   outputs = [
     "out"
     "doc"
+    "man"
     "python"
   ];
 
@@ -58,7 +59,9 @@ stdenv.mkDerivation (finalAttrs: {
     (lib.mesonEnable "mysql" withMysql)
     (lib.mesonEnable "netconf" false) # missing libyang-cpp, sysinfo, libsysrepo-cpp
     (lib.mesonEnable "postgresql" withPostgresql)
     (lib.mesonOption "localstatedir" "/var")
     (lib.mesonOption "runstatedir" "/run")
+    "--mandir=\${man}/share/man"
   ];
 
   postConfigure = ''
```

leads to

```
failed: builder for '/nix/store/7sy7h93xxmxmhwaqia7h87aj4h907mxz-kea-3.0.0.drv' failed to produce output path for output 'man' at '/nix/store/7sy7h93xxmxmhwaqia7h87aj4h907mxz-kea-3.0.0.drv.chroot/nix/store/gq6j4vvxpndsk7xhkh76ikflfi2hyycc-kea-3.0.0-man'
```

The manual installation is somehow broken, and I'm not yet sure why. Hence, I decided to drop the man output for now.

Also, note how it sets mandir twice now. Setting it explicitly is redundant.

```
Build Options:        -Dauto_features=enabled -Dwrap_mode=nodownload -Dcrypto=openssl -Dkrb5=enabled -Dmysql=enabled -Dnetconf=disabled -Dpostgresql=enabled -Dlocalstatedir=/var -Drunstatedir=/run -Dprefix=/nix/store/khpxymdhk9cx937z9svvn7zh68ay6mjk-kea-3.0.0 -Dbindir=/nix/store/khpxymdhk9cx937z9svvn7zh68ay6mjk-kea-3.0.0/bin -Dincludedir=/nix/store/khpxymdhk9cx937z9svvn7zh68ay6mjk-kea-3.0.0/include -Dinfodir=/nix/store/khpxymdhk9cx937z9svvn7zh68ay6mjk-kea-3.0.0/share/info -Dlibdir=/nix/store/khpxymdhk9cx937z9svvn7zh68ay6mjk-kea-3.0.0/lib -Dlibexecdir=/nix/store/khpxymdhk9cx937z9svvn7zh68ay6mjk-kea-3.0.0/libexec -Dlocaledir=/nix/store/khpxymdhk9cx937z9svvn7zh68ay6mjk-kea-3.0.0/share/locale "-Dmandir=/nix/store/gq6j4vvxpndsk7xhkh76ikflfi2hyycc-kea-3.0.0-man/share/man" -Dsbindir=/nix/store/khpxymdhk9cx937z9svvn7zh68ay6mjk-kea-3.0.0/sbin -Dbuildtype=plain
```
