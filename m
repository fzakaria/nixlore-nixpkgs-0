From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] less-unstable: init at 712
Date: Thu, 16 Apr 2026 13:40:14 +0000
Message-ID: <510218.rc3093604332@nixpkgs.nixlore.dev>
In-Reply-To: <510218.patch.1da9d90af9a9@nixpkgs.nixlore.dev>
References: <510218@nixpkgs.nixlore.dev> <510218.patch.1da9d90af9a9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510218#discussion_r3093604332
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/le/less-unstable/package.nix b/pkgs/by-name/le/less-unstable/package.nix
> @@ -0,0 +1,37 @@
> [...]
> +  preBuild = ''
> +    gcc --output buildgen buildgen.c
> +    cat *.c | ./buildgen funcs >funcs.h
> +    perl mkhelp.pl less.hlp >help.c
> +    perl mkhelp.pl less.hlp >less.nro
> +    substituteInPlace less{key,echo}.nro.VER \
> +      --replace-fail '@@VERSION@@' "${finalAttrs.version}" \
> +      --replace-fail '@@DATE@@' "$(date +%Y-%m-%d)"

```suggestion
      --replace-fail '@@DATE@@' "$(date --utc --date='@$SOURCE_DATE_EPOCH' +%Y-%m-%d)"
```
