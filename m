From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] lib.options: several small performance cleanups
Date: Sun, 10 May 2026 12:38:58 +0000
Message-ID: <517802.rc3214856074@nixpkgs.nixlore.dev>
In-Reply-To: <517802.patch.e037573b25d0@nixpkgs.nixlore.dev>
References: <517802@nixpkgs.nixlore.dev> <517802.patch.e037573b25d0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517802#discussion_r3214856074
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/options.nix b/lib/options.nix
> @@ -421,25 +430,26 @@ rec {
> [...]
> -      lib.concatStrings list
> -    else if all isInt list && all (x: x == head list) list then
> -      head list
> +    if length defs == 1 then
> +      (head defs).value
>      else
> -      throw "Cannot merge definitions of `${showOption loc}'. Definition values:${showDefs defs}";
> +      let

👍
