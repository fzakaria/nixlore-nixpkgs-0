From: "quantenzitrone" <quantenzitrone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib.licenses: add compound licenses
Date: Sun, 28 Dec 2025 11:44:11 +0000
Message-ID: <468378.rc2649650353@nixpkgs.nixlore.dev>
In-Reply-To: <468378.patch.dbdb37908f53@nixpkgs.nixlore.dev>
References: <468378@nixpkgs.nixlore.dev> <468378.patch.dbdb37908f53@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468378#discussion_r2649650353
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/licenses/operators.nix b/lib/licenses/operators.nix
> @@ -0,0 +1,85 @@
> [...]
> +    ```
> +
> +    # Arguments
> +
> +    - [base] Possible license to chose from
> +    - [mod] Other possible license to chose from
> +  */
> +  OR = base: mod: {

wouldn't it make more sense for `AND` and `OR` to take a list of licenses as argument?
if i think about some of the xorg packages i added licenses for like:
https://github.com/NixOS/nixpkgs/blob/b36dbc87167907c7de2ec4649b15f445b08a40d9/pkgs/by-name/li/libx11/package.nix#L72-L87
converting that to a compound license with just 2 licenses per compound would look horrible:
```nix
  license =
    with lib.licenses;
    (AND (AND (AND (AND (AND (AND (AND (AND (AND mit mitOpenGroup) x11) hpndDoc) hpndSellVariant) tekHvcLicense) hpndDocSell) hpnd) bsd1) isc);
```

or i would use something like this, which is also kinda horrible:
```nix
  license =
    with lib.licenses;
    lib.pipe mit [
      (AND mitOpenGroup)
      (AND x11)
      (AND hpndDoc)
      (AND hpndSellVariant)
      (AND tekHvcLicense)
      (AND hpndDocSell)
      (AND hpnd)
      (AND bsd1)
      (AND isc)
    ];
```
