From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] renode: rename binary name
Date: Wed, 17 Dec 2025 12:25:06 +0000
Message-ID: <471496.rc2626861191@nixpkgs.nixlore.dev>
In-Reply-To: <471496.patch.0ef272c7e932@nixpkgs.nixlore.dev>
References: <471496@nixpkgs.nixlore.dev> <471496.patch.0ef272c7e932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471496#discussion_r2626861191
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/renode/package.nix b/pkgs/by-name/re/renode/package.nix
> @@ -174,6 +183,10 @@ buildDotnetModule rec {
>        --set LOCALE_ARCHIVE "${glibcLocales}/lib/locale/locale-archive" \
>    '';
>  
> +  postFixup = ''
> +    mv $out/bin/Renode $out/bin/renode

```suggestion
    ln -s $out/bin/Renode $out/bin/renode
```

Are we intentionally breaking user experience here?
