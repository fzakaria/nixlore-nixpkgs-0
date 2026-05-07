From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/i18n: fix eval for non-glibc systems (e.g. musl)
Date: Thu, 07 May 2026 17:40:33 +0000
Message-ID: <514825.rc3203537060@nixpkgs.nixlore.dev>
In-Reply-To: <514825.rc3178005102@nixpkgs.nixlore.dev>
References: <514825@nixpkgs.nixlore.dev> <514825.rc3178005102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514825#discussion_r3203537060
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/xrdp.nix b/nixos/modules/services/networking/xrdp.nix
> @@ -40,7 +40,9 @@ let
>      # Ensure that clipboard works for non-ASCII characters
>      sed -i -e '/.*SessionVariables.*/ a\
>      LANG=${config.i18n.defaultLocale}\
> -    LOCALE_ARCHIVE=${config.i18n.glibcLocales}/lib/locale/locale-archive
> +    ${lib.optionalString (
> +      config.i18n.glibcLocales != null
> +    ) "LOCALE_ARCHIVE=${config.i18n.glibcLocales}/lib/locale/locale-archive"}

not sure if blank lines would impact its config parser, so adjusted to avoid any blank line.

```
$ diff -u $old/sesman.init $new/sesman.init
@@ -48,7 +48,6 @@
 ; This will override any setting of the same environment variable
 ; in the [SessionVariables] section.
 LANG=en_US.UTF-8
-LOCALE_ARCHIVE=/nix/store/ixwkqnr01rip84cag4l410zrg4zdf167-glibc-locales-2.42-61/lib/locale/locale-archive
 #PassShellAsEnv=XRDP_ALTERNATE_SHELL
 ; On Linux systems, the Xorg X11 server is normally invoked using
 ; no_new_privs to avoid problems if the executable is suid. This may,
@@ -201,7 +200,6 @@

 [SessionVariables]
 LANG=en_US.UTF-8
-LOCALE_ARCHIVE=/nix/store/ixwkqnr01rip84cag4l410zrg4zdf167-glibc-locales-2.42-61/lib/locale/locale-archive
 PULSE_SCRIPT=/nix/store/663450xkmj16mlb67z28pc6km3vlbvwh-xrdp-0.10.6/etc/xrdp/pulse/default.pa

 [Xorg]
```
