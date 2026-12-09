From: "thelolcoder2007" <thelolcoder2007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hockeypuck-web: move to hockeypuck.passthru.web
Date: Wed, 09 Dec 2026 06:37:26 +0000
Message-ID: <589585.rc4852561961@nixpkgs.nixlore.dev>
In-Reply-To: <589585.patch.50bc1eb7cf4d@nixpkgs.nixlore.dev>
References: <589585@nixpkgs.nixlore.dev> <589585.patch.50bc1eb7cf4d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589585#discussion_r4852561961
X-GitHub-Login: thelolcoder2007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -1251,6 +1251,7 @@ mapAliases {
>    hiPrio = warnAlias "'hiPrio' has been removed from pkgs, use `lib.hiPrio` instead" lib.hiPrio; # Added 2025-10-30
>    hiraeth = throw "hiraeth has been removed due to being unmaintained upstream";
>    hobbes = throw "hobbes has been removed, as it does not build with supported LLVM versions"; # Added 2025-08-20
> +  hockeypuck-web = warnAlias "'hockeypuck-web' has been renamed to 'hockeypuck.web'"; # Added 2026-11-27

If you warn for an alias, please still assign the old `hockeypuck-web` to said variable. If you do not support it, please `throw` instead of `warnAlias`. This currently has an eval error, since `warnAlias` takes two arguments (warning to print, object to assign)
