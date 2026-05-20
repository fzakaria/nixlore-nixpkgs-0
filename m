From: "DarkOnion0" <DarkOnion0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] assaultcube: add Darwin support
Date: Wed, 20 May 2026 21:02:18 +0000
Message-ID: <522057.rc3277153904@nixpkgs.nixlore.dev>
In-Reply-To: <522057.patch.064c910eefb6@nixpkgs.nixlore.dev>
References: <522057@nixpkgs.nixlore.dev> <522057.patch.064c910eefb6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522057#discussion_r3277153904
X-GitHub-Login: DarkOnion0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/as/assaultcube/package.nix b/pkgs/by-name/as/assaultcube/package.nix
> @@ -80,28 +103,26 @@ stdenv.mkDerivation (finalAttrs: {
>  
>      cp -r config packages $out/share/games/assaultcube
>  
> -    if (test -e source/src/ac_client) then

The if statement must be preserved, since `ac_client` is only built if `client` is set to true (see [line 81](https://github.com/philocalyst/nixpkgs/blob/fc03c0e932a713a4f2541c84abe7a8cb90a652d7/pkgs/by-name/as/assaultcube/package.nix#L81)).

I do admit that using bash code rather than directly using the nix var in order to condition some install steps is quite error-prone. Thus, migrating the if condition from bash to nix using the `client` var would be quite a nice fix!

To see it by yourself just run on your branch:
```bash
$ NIXPKGS_ALLOW_UNFREE=1 nix repl --impure

nix-repl> :lf .
nix-repl> :b (legacyPackages.aarch64-darwin.assaultcube.override {client = false;})
```
