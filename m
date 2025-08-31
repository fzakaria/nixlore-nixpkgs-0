From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] lib.attrsets.genAttrs': init
Date: Sun, 31 Aug 2025 08:58:13 +0000
Message-ID: <436434.rc2312342810@nixpkgs.nixlore.dev>
In-Reply-To: <436434.rc2312318789@nixpkgs.nixlore.dev>
References: <436434@nixpkgs.nixlore.dev> <436434.rc2312318789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436434#discussion_r2312342810
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/attrsets.nix b/lib/attrsets.nix
> @@ -1216,7 +1216,40 @@ rec {
> [...]
>    */
> -  genAttrs = names: f: listToAttrs (map (n: nameValuePair n (f n)) names);
> +  genAttrs = names: f: genAttrs' names (n: nameValuePair n (f n));
> +
> +  /**
> +    Like `genAttrs`, but allows the name of each attribute to be specified in addition to the value.
> +    The applied function should return both the new name and value as a `nameValuePair`.
> +

Ah sorry i got a type myself there `preceding` should be -> `subsequent`
