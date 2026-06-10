From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] lib.modules: small optimizations
Date: Wed, 10 Jun 2026 19:57:14 +0000
Message-ID: <517881.rc3391139393@nixpkgs.nixlore.dev>
In-Reply-To: <517881.patch.89a82e0ec77d@nixpkgs.nixlore.dev>
References: <517881@nixpkgs.nixlore.dev> <517881.patch.89a82e0ec77d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517881#discussion_r3391139393
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/modules.nix b/lib/modules.nix
> @@ -1412,13 +1415,16 @@ let
> [...]
>      def:
> -    if def._type or "" == "merge" then
> -      concatMap dischargeProperties def.contents
> -    else if def._type or "" == "if" then
> -      if isBool def.condition then
> -        if def.condition then dischargeProperties def.content else [ ]
> +    if def ? _type then
> +      if def._type == "if" then

Same here.
