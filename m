From: "squat" <squat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linkding: init at v1.45.0
Date: Tue, 14 Apr 2026 11:05:26 +0000
Message-ID: <509346.rc3078974534@nixpkgs.nixlore.dev>
In-Reply-To: <509346.rc3074901059@nixpkgs.nixlore.dev>
References: <509346@nixpkgs.nixlore.dev> <509346.rc3074901059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509346#discussion_r3078974534
X-GitHub-Login: squat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/linkding.nix b/nixos/modules/services/web-apps/linkding.nix
> @@ -0,0 +1,404 @@
> [...]
> +      example = {
> +        LD_DISABLE_BACKGROUND_TASKS = "True";
> +        LD_DISABLE_URL_VALIDATION = "True";
> +        LD_ENABLE_OIDC = "True";
> +      };
> +      description = ''
> +        Additional environment variables passed to linkding.
> +        Refer to the [linkding documentation](https://github.com/sissbruecker/linkding/blob/master/docs/Options.md)

urg, when I try to do substitute the rev from the package in there via `${cfg.package.rev}` I get the following error:
```shell
       >        … while evaluating the attribute 'description'
       >          at /nix/store/hl3cha3yw07g9hfql1i2wjahillm9mdw-source/nixos/modules/services/web-apps/linkding.nix:102:7:
       >           101|       };
       >           102|       description = ''
       >              |       ^
       >           103|         Additional environment variables passed to linkding.
       >
       >        error: attribute 'services' missing
       >        at /nix/store/hl3cha3yw07g9hfql1i2wjahillm9mdw-source/nixos/modules/services/web-apps/linkding.nix:18:9:
       >            17|
       >            18|   cfg = config.services.linkding;
       >              |         ^
       >            19| in
       > Cacheable portion of option doc build failed.
       > Usually this means that an option attribute that ends up in documentation (eg `default` or `description`) depends on the restricted module arguments `config` or `pkgs`.
```
Was there a different way you imagined rather than referencing the package revision, or is this simply not doable? For now I replaced this with a link to the website's option list: https://linkding.link/options/
