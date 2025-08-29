From: "mrcjkb" <mrcjkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lux-cli: 0.15.1 -> 0.17.0
Date: Fri, 29 Aug 2025 13:23:08 +0000
Message-ID: <438110.rc2310155235@nixpkgs.nixlore.dev>
In-Reply-To: <438110.rc2309317746@nixpkgs.nixlore.dev>
References: <438110@nixpkgs.nixlore.dev> <438110.rc2309317746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438110#discussion_r2310155235
X-GitHub-Login: mrcjkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lu/lux-cli/package.nix b/pkgs/by-name/lu/lux-cli/package.nix
> @@ -40,6 +41,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
>    nativeBuildInputs = [
>      installShellFiles
>      makeWrapper
> +    perl

Hmm, it also fails if I add

```nix
  buildNoDefaultFeatures = true;
  buildFeatures = [
    "lua54"
    "gpgme"
  ];
```

to explicitly prevent it from enabling the `vendored` feature,
even if I remove the `xtask` calls.

I think the nix builder is trying to build everything it finds in the `Cargo.lock` file, regardless of whether it's needed or not.
So for now, let's leave `perl` in the `nativeBuildInputs`.
