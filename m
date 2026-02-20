From: "matshch" <matshch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib.licenses: add compound licenses
Date: Fri, 20 Feb 2026 15:56:48 +0000
Message-ID: <468378.rc2833903691@nixpkgs.nixlore.dev>
In-Reply-To: <468378.patch.bb8e1c54e9b9@nixpkgs.nixlore.dev>
References: <468378@nixpkgs.nixlore.dev> <468378.patch.bb8e1c54e9b9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468378#discussion_r2833903691
X-GitHub-Login: matshch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/licenses/helpers.nix b/lib/licenses/helpers.nix
> @@ -0,0 +1,152 @@
> [...]
> +      OR = if permissive then lib.any else lib.all;
> +      AND = if permissive then lib.all else lib.any;
> +    in
> +    if license.licenseType == "simple" then
> +      predicate license
> +    else if license.licenseType == "compound" then
> +      if license.operator == "OR" then
> +        OR (x: evaluateProperty predicate permissive x) license.licenses

You can extract the parenthesis into a partially applied function, like:
```nix
let
  applyPredicate = evaluateProperty predicate permissive;
in
  ...
  OR applyPredicate license.licenses
```
Or you can even take it a step further:
```nix
let
  applyPredicate = evaluateProperty predicate permissive;
  OR = (if permissive then lib.any else lib.all) applyPredicate;
  AND = (if permissive then lib.all else lib.any) applyPredicate;
in
  ...
  OR license.licenses
```
