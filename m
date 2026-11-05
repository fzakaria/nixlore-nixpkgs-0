From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mkProtonBinDerivation: init
Date: Thu, 05 Nov 2026 19:22:51 +0000
Message-ID: <580401.rc4484980053@nixpkgs.nixlore.dev>
In-Reply-To: <580401.patch.9db00fa9e88c@nixpkgs.nixlore.dev>
References: <580401@nixpkgs.nixlore.dev> <580401.patch.9db00fa9e88c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580401#discussion_r4484980053
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/proton/mk-proton-bin-derivation.nix b/pkgs/build-support/proton/mk-proton-bin-derivation.nix
> @@ -0,0 +1,140 @@
> [...]
> +    finalAttrs:
> +    {
> +      passthru ? { },
> +      meta ? { },
> +      ...
> +    }@args:
> +    {
> +      steamDisplayName = args.steamDisplayName or finalAttrs.pname;

I think convention with extendDrvArgs has been so far, that all custom args should be listed.

i.e.

```suggestion
  extendDrvArgs =
    finalAttrs:
    {
      passthru ? { },
      meta ? { },
      steamDisplayName ? finalAttrs.pname;
      ...
    }@args:
    {
      inherit steamDisplayName;
```
