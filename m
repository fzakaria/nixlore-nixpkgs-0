From: "znaniye" <znaniye@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] renode: rename binary name
Date: Wed, 17 Dec 2025 12:31:10 +0000
Message-ID: <471496.rc2626879482@nixpkgs.nixlore.dev>
In-Reply-To: <471496.rc2626861191@nixpkgs.nixlore.dev>
References: <471496@nixpkgs.nixlore.dev> <471496.rc2626861191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471496#discussion_r2626879482
X-GitHub-Login: znaniye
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

The upstream `renode` provides the binary in lower case, so I think would be better to follow that pattern. Do you think a symbolic link would be preferable here?
