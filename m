From: "pancaek" <pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] installFonts: add `{include,exclude}Fonts`
Date: Sun, 26 Apr 2026 20:28:45 +0000
Message-ID: <513516.rc3144112424@nixpkgs.nixlore.dev>
In-Reply-To: <513516.r4177415559@nixpkgs.nixlore.dev>
References: <513516@nixpkgs.nixlore.dev> <513516.r4177415559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513516#discussion_r3144112424
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/setup-hooks/install-fonts.sh b/pkgs/build-support/setup-hooks/install-fonts.sh
> @@ -29,7 +29,33 @@ installFont() {
> [...]
> -  find -iname "*.$1" -print0 | xargs -0 -r install -m644 -D -t "$2"
> +  local ext="$1"
> +  local targetDir="$2"
> +  local findExpr=()
> +
> +  set -f
> +  includeFonts=(${includeFonts[@]})
> +  excludeFonts=(${includeFonts[@]})

```suggestion
  excludeFonts=(${excludeFonts[@]})
```
typo? :p
