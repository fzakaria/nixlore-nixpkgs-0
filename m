From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] renode: bump dotnet 9 -> 10
Date: Wed, 27 May 2026 17:42:57 +0000
Message-ID: <524027.rc3312697120@nixpkgs.nixlore.dev>
In-Reply-To: <524027.patch.02c7353e8a4e@nixpkgs.nixlore.dev>
References: <524027@nixpkgs.nixlore.dev> <524027.patch.02c7353e8a4e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524027#discussion_r3312697120
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/renode/package.nix b/pkgs/by-name/re/renode/package.nix
> @@ -102,15 +108,14 @@ buildDotnetModule rec {
>  
>    # https://github.com/NixOS/nixpkgs/issues/38991
>    # bash: warning: setlocale: LC_ALL: cannot change locale (en_US.UTF-8)
> -  env.LOCALE_ARCHIVE = "${glibcLocales}/lib/locale/locale-archive";
> +  env.LOCALE_ARCHIVE = "${glibcLocalesUtf8}/lib/locale/locale-archive";

I don't think this is needed at build time, I don't see this message in logs and it produces the same output (minus some non-determinisms like time stamps).
