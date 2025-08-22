From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchFromSavannah: deprecate
Date: Fri, 22 Aug 2025 21:38:38 +0000
Message-ID: <435964.rc2294796286@nixpkgs.nixlore.dev>
In-Reply-To: <435964.r3146198709@nixpkgs.nixlore.dev>
References: <435964@nixpkgs.nixlore.dev> <435964.r3146198709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435964#discussion_r2294796286
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/ruby/default.nix b/pkgs/development/interpreters/ruby/default.nix
> @@ -231,8 +228,7 @@ let
>  
>            postPatch = ''
>              sed -i configure.ac -e '/config.guess/d'
> -            cp --remove-destination ${config}/config.guess tool/
> -            cp --remove-destination ${config}/config.sub tool/
> +            cp --remove-destination ${autoconf}/share/autoconf/build-aux/config.{guess,sub} tool/

```suggestion
            # Ruby >= 2.1.0 tries to download config.{guess,sub}; copy it from autoconf instead.
            cp --remove-destination ${autoconf}/share/autoconf/build-aux/config.{guess,sub} tool/
```
