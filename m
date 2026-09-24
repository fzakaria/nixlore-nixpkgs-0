From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] emacs/wrapper: add support for fonts in Linux
Date: Thu, 24 Sep 2026 19:58:37 +0000
Message-ID: <563175.rc4097883163@nixpkgs.nixlore.dev>
In-Reply-To: <563175.patch.569e3181317d@nixpkgs.nixlore.dev>
References: <563175@nixpkgs.nixlore.dev> <563175.patch.569e3181317d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563175#discussion_r4097883163
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/build-support/wrapper.nix b/pkgs/applications/editors/emacs/build-support/wrapper.nix
> @@ -33,178 +33,192 @@
> [...]
> 
> -          # Byte-compiling improves start-up time only slightly, but costs nothing.
> -          $emacs/bin/emacs --batch -f batch-byte-compile "$siteStart" "$subdirs"
> +  fontconfigFile =
> +    if withFontconfig then
> +      makeFontsConf {
> +        fontDirectories = [ "${deps}/share/fonts" ];
> +      }

I am not a fan of using the `makeFontsConf`-generated config file in the wrapper because:

- it contains logic unrelated to this wrapper
- it _replaces_ /etc/fonts/fonts.conf instead of _extending_ it.

To fixes these issues, I propose to use this config file as `FONTCONFIG_FILE`:
```xml
<?xml version="1.0"?>
<!DOCTYPE fontconfig SYSTEM "urn:fontconfig:fonts.dtd">
<fontconfig>
<description>Extent the standard config to add fonts of Emacs withPackages wrapper</description>
<dir>@deps@</dir>
<include ignore_missing="yes">/etc/fonts/fonts.conf</include>
</fontconfig>
```
