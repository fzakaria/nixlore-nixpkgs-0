From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib.licenses: add compound licenses
Date: Sat, 06 Dec 2025 20:30:51 +0000
Message-ID: <468378.rc2595426783@nixpkgs.nixlore.dev>
In-Reply-To: <468378.patch.bb8e1c54e9b9@nixpkgs.nixlore.dev>
References: <468378@nixpkgs.nixlore.dev> <468378.patch.bb8e1c54e9b9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468378#discussion_r2595426783
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/licenses/helpers.nix b/lib/licenses/helpers.nix
> @@ -0,0 +1,133 @@
> [...]
> +    toSpdxExpression :: AttrSet -> String
> +    ```
> +
> +    # Arguments
> +
> +    - [license] Licenses which to convert to spdx expression
> +  */
> +  toSpdxExpression =

Could probably leave the "expression" part out; this also works for simple licenses as license expressions are a superset.

```suggestion
  toSpdx =
```

It also makes sense to do e.g. `toSpdx asl20` to get a simple license's spdx identifier in a generic and clean manner instead of raw attribute access.

I think I'd prefer `toSPDX` aesthetically though as that'd be in line with `toJSON` et al.
