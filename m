From: "Adda0" <Adda0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] anytype: 0.54.11 -> 0.55.5
Date: Thu, 21 May 2026 14:41:01 +0000
Message-ID: <520906.rc3282025682@nixpkgs.nixlore.dev>
In-Reply-To: <520906.patch.2684678b1ebb@nixpkgs.nixlore.dev>
References: <520906@nixpkgs.nixlore.dev> <520906.patch.2684678b1ebb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520906#discussion_r3282025682
X-GitHub-Login: Adda0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/an/anytype/package.nix b/pkgs/by-name/an/anytype/package.nix
> @@ -60,26 +119,53 @@ buildNpmPackage (finalAttrs: {
> [...]
> +  '';
> +
>    buildPhase = ''
>      runHook preBuild
>  
> +    # Building keytar against electron's ABI
> +    # Trying to build in temp dir, will not work duo to the keytar calling the node -p require('node-addon-api').include_dir
> +    # but building inside the node_modules/keytar will find the ../node-addon-api automaticly

```suggestion
    # Trying to build in temp dir, will not work due to the keytar calling the node -p require('node-addon-api').include_dir
    # but building inside the node_modules/keytar will find the ../node-addon-api automatically
```
nit: Typos.
