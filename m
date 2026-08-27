From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fetchurl: enable strictDeps, rework mirrorsFile
Date: Thu, 27 Aug 2026 05:31:25 +0000
Message-ID: <552662.rc3868987009@nixpkgs.nixlore.dev>
In-Reply-To: <552662.patch.0951abd8d2c4@nixpkgs.nixlore.dev>
References: <552662@nixpkgs.nixlore.dev> <552662.patch.0951abd8d2c4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552662#discussion_r3868987009
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchurl/default.nix b/pkgs/build-support/fetchurl/default.nix
> @@ -286,7 +277,7 @@ lib.extendMkDerivation {
>        finalHashColonMatch = match "([^:]+)[:](.*)" finalAttrs.hash;
>      in
>  
> -    derivationArgs
> +    (removeAttrs derivationArgs [ "env" ])

The `env` attribute will always get overwritten.
No need to create a filtered attrset.

```suggestion
    derivationArgs
```
