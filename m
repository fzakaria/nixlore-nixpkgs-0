From: "Adda0" <Adda0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] anytype: add custom update script
Date: Mon, 08 Sep 2025 12:37:07 +0000
Message-ID: <441095.rc2330113552@nixpkgs.nixlore.dev>
In-Reply-To: <441095.patch.1de0558391e4@nixpkgs.nixlore.dev>
References: <441095@nixpkgs.nixlore.dev> <441095.patch.1de0558391e4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441095#discussion_r2330113552
X-GitHub-Login: Adda0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/an/anytype/package.nix b/pkgs/by-name/an/anytype/package.nix
> @@ -62,7 +58,7 @@ buildNpmPackage {
>      cp -r ${anytype-heart}/lib dist/
>      cp -r ${anytype-heart}/bin/anytypeHelper dist/
>  
> -    for lang in ${locales}/locales/*; do
> +    for lang in $locales/locales/*; do

I cannot say I understand this change. Do we not want to access the nix store path of `locales` repository, which is what `${locales}` does?
