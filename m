From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] waylandpp: don't wrap `env.FONTCONFIG_FILE` string in list
Date: Sat, 21 Feb 2026 01:57:09 +0000
Message-ID: <492622.rc2835686040@nixpkgs.nixlore.dev>
In-Reply-To: <492622.patch.b304e9190932@nixpkgs.nixlore.dev>
References: <492622@nixpkgs.nixlore.dev> <492622.patch.b304e9190932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492622#discussion_r2835686040
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/waylandpp/default.nix b/pkgs/development/libraries/waylandpp/default.nix
> @@ -34,7 +34,7 @@ stdenv.mkDerivation (finalAttrs: {
>    ];
>  
>    # Complains about not being able to find the fontconfig config file otherwise
> -  env.FONTCONFIG_FILE = lib.optional docSupport (makeFontsConf {
> +  env.FONTCONFIG_FILE = lib.optionalString docSupport (makeFontsConf {
>      fontDirectories = [ ];
>    });

Using `optionalAttrs` would be even better.

```suggestion
  env = lib.optionalAttrs docSupport {
    FONTCONFIG_FILE = makeFontsConf {
      fontDirectories = [ ];
    };
  };
```
