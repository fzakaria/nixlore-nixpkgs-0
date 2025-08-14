From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.attrsets.foldAttrs': init
Date: Thu, 14 Aug 2025 13:22:11 +0000
Message-ID: <427473.rc2276623381@nixpkgs.nixlore.dev>
In-Reply-To: <427473.patch.d5af9fbb0817@nixpkgs.nixlore.dev>
References: <427473@nixpkgs.nixlore.dev> <427473.patch.d5af9fbb0817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427473#discussion_r2276623381
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/attrsets.nix b/lib/attrsets.nix
> @@ -826,6 +826,48 @@ rec {
> [...]
> +    ```
> +
> +    # Examples
> +    :::{.example}
> +    ## `lib.attrsets.foldAttrs'` usage example
> +
> +    ```nix
> +    foldAttrs' (name: item: acc: ["${name}${toString item}"] ++ acc) [] [{ a = 2; b = 3; } { a = 4; }]

This example is equivalent to the existing

```nix
    zipAttrsWith (name: values: map (v: name + toString v) values) [{ a = 2; b = 3; } { a = 4; }]
```

Only missing feature would be the accumulator. But the mentioned use-cases didn't really convince the need for that.
