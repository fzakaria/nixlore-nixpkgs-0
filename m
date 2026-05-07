From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] types.attrList: init
Date: Thu, 07 May 2026 15:21:26 +0000
Message-ID: <510698.rc3202612464@nixpkgs.nixlore.dev>
In-Reply-To: <510698.patch.ae142b573887@nixpkgs.nixlore.dev>
References: <510698@nixpkgs.nixlore.dev> <510698.patch.ae142b573887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510698#discussion_r3202612464
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/types.nix b/lib/types.nix
> @@ -798,6 +805,174 @@ rec {
> [...]
> +                };
> +
> +            # Extract { file, key, value, prio, overridePrio } from a single-key attrset,
> +            # optionally wrapped in mkOrder at the element level (list format).
> +            extractItem =
> +              file: raw:
> +              let
> +                hasOrder = raw._type or null == "order";

```suggestion
                hasOrder = isType "order" raw;
```
