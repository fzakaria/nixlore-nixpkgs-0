From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] guileImportsCheckHook: init and convert various
Date: Sun, 13 Sep 2026 18:34:21 +0000
Message-ID: <562657.rc4000489272@nixpkgs.nixlore.dev>
In-Reply-To: <562657.rc3997963537@nixpkgs.nixlore.dev>
References: <562657@nixpkgs.nixlore.dev> <562657.rc3997963537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562657#discussion_r4000489272
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gu/guileImportsCheckHook/guileImportsCheckHook.sh b/pkgs/by-name/gu/guileImportsCheckHook/guileImportsCheckHook.sh
> @@ -0,0 +1,20 @@
> [...]
> +
> +  if [[ -n "${guileImportsCheck[*]-}" ]]; then
> +    echo "Check whether the following modules can be imported: ${guileImportsCheck[*]}"
> +    for i in "${guileImportsCheck[@]}"
> +    do
> +      # prevent guile from trying to AOT compile during import
> +      # guile can't find the library to import unless we set this
> +     GUILE_LOAD_PATH="$out/share/guile/site/@gversion@" GUILE_AUTO_COMPILE=0 @guile@ -c "(use-modules (${i}))"

Ah nice catch.
