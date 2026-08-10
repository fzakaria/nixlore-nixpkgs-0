From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib: replace `map (x: x.attr)` with `catAttrs`
Date: Mon, 10 Aug 2026 15:02:37 +0000
Message-ID: <551152.rc3750706096@nixpkgs.nixlore.dev>
In-Reply-To: <551152.patch.741494f04db5@nixpkgs.nixlore.dev>
References: <551152@nixpkgs.nixlore.dev> <551152.patch.741494f04db5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551152#discussion_r3750706096
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/modules.nix b/lib/modules.nix
> @@ -1148,8 +1148,8 @@ let
>      // {
>        value = addErrorContext "while evaluating the option `${showOption loc}':" value;
>        inherit (res.defsFinal') highestPrio;
> -      definitions = map (def: def.value) res.defsFinal;
> -      files = map (def: def.file) res.defsFinal;
> +      definitions = catAttrs "value" res.defsFinal;

I guess these are the load-bearing gains for the minimal nixos stats
