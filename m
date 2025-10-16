From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] perl.pkgs.Test2Harness: doCheck = false when building native musl/llvm
Date: Thu, 16 Oct 2025 21:07:52 +0000
Message-ID: <451665.rc2437471121@nixpkgs.nixlore.dev>
In-Reply-To: <451665.patch.91e5fadb16be@nixpkgs.nixlore.dev>
References: <451665@nixpkgs.nixlore.dev> <451665.patch.91e5fadb16be@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451665#discussion_r2437471121
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
> @@ -33309,7 +33309,14 @@ with self;
> [...]
> +    # checks on native musl/llvm also fail
> +    doCheck =
> +      if stdenv.hostPlatform.isRiscV then
> +        false
> +      else if (stdenv.hostPlatform.useLLVM && !stdenv.hostPlatform.isGnu) then
> +        false
> +      else
> +        true;

```suggestion
    doCheck = !stdenv.hostPlatform.isRiscV && (stdenv.hostPlatform.useLLVM && !stdenv.hostPlatform.isGnu);
```
