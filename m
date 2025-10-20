From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/test-driver: use vhost-device-vsock for SSH backdoor
Date: Mon, 20 Oct 2025 15:34:19 +0000
Message-ID: <453305.rc2445373816@nixpkgs.nixlore.dev>
In-Reply-To: <453305.patch.28a450372a2a@nixpkgs.nixlore.dev>
References: <453305@nixpkgs.nixlore.dev> <453305.patch.28a450372a2a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453305#discussion_r2445373816
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/testing/run.nix b/nixos/lib/testing/run.nix
> @@ -125,11 +129,13 @@ in
> [...]
> -    };
> +    test = lib.asserts.checkAssertWarn config.assertions config.warnings (
> +      lib.lazyDerivation {
> +        # lazyDerivation improves performance when only passthru items and/or meta are used.
> +        derivation = config.rawTestDerivation;
> +        inherit (config) passthru meta;
> +      }
> +    );

Let's avoid evaluating the assertions for `meta`, so that its info can be retrieved efficiently.
Instead, we can perform the checks when the test derivation is instantiated, ie:
`check (lazyDerivation pkg meta)` --->
`lazyDerivation (check pkg) meta`

```suggestion
    test =
      # lazyDerivation improves performance when only passthru items and/or meta are used.
      lib.lazyDerivation {
        derivation = lib.asserts.checkAssertWarn config.assertions config.warnings config.rawTestDerivation;
        inherit (config) passthru meta;
      };
```

If all is well, this also minimizes the evaluation that needs to be done *before* the separate but connected interactive configuration is evaluated for `driverInteractive`, but we should probably re-add the checks there, considering that it's not the test derivation.
That adds a reason to remember checkedness. I'll facilitate that with https://github.com/NixOS/nixpkgs/pull/207187#pullrequestreview-3356918349

For now I think it's fine to just apply the suggestion. That way we don't accidentally cause an eval performance regression.
