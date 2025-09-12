From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: replace "yes" else "no" usages to lib.boolToYesNo
Date: Fri, 12 Sep 2025 17:34:15 +0000
Message-ID: <442387.rc2345008212@nixpkgs.nixlore.dev>
In-Reply-To: <442387.patch.80f12557f586@nixpkgs.nixlore.dev>
References: <442387@nixpkgs.nixlore.dev> <442387.patch.80f12557f586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442387#discussion_r2345008212
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/strongswan-swanctl/param-constructors.nix b/nixos/modules/services/networking/strongswan-swanctl/param-constructors.nix
> @@ -97,7 +97,7 @@ rec {
>        default = null;
>        description = documentDefault description strongswanDefault;
>      };
> -    render = single (b: if b then "yes" else "no");
> +    render = single (b: boolToYesNo b);

Could do this:

```suggestion
    render = single boolToYesNo;
```

Since `boolToYesNo` is a function of one argument, `x: boolToYesNo x` is equivalent.
