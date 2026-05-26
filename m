From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scx.cscheds: move env variable into env for structuredAttrs
Date: Tue, 26 May 2026 09:18:53 +0000
Message-ID: <524091.rc3302674286@nixpkgs.nixlore.dev>
In-Reply-To: <524091.patch.fb024fd1072e@nixpkgs.nixlore.dev>
References: <524091@nixpkgs.nixlore.dev> <524091.patch.fb024fd1072e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524091#discussion_r3302674286
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/scx/scx_cscheds.nix b/pkgs/os-specific/linux/scx/scx_cscheds.nix
> @@ -49,7 +49,7 @@ llvmPackages.stdenv.mkDerivation (finalAttrs: {
>    ];
>  
>    __structuredAttrs = true;
> -  EXPECTED_SCHEDULERS = finalAttrs.passthru.schedulers;
> +  env.EXPECTED_SCHEDULERS = finalAttrs.passthru.schedulers;

Lists can't be env attributes, fails to eval with

```
       error: The `env` attribute set can only contain derivation, string, boolean or integer attributes. The `EXPECTED_SCHEDULERS` attribute is of type list.

       note: trace involved the following derivations:
       derivation 'man-paths'
       derivation 'scx_full-1.1.1'
       derivation 'scx_cscheds-0-unstable-2026-01-13'
```
