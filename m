From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] distrobox: ensure grep is in the PATH
Date: Wed, 19 Nov 2025 03:20:00 +0000
Message-ID: <463010.rc2540363291@nixpkgs.nixlore.dev>
In-Reply-To: <463010.patch.7db9bcded434@nixpkgs.nixlore.dev>
References: <463010@nixpkgs.nixlore.dev> <463010.patch.7db9bcded434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463010#discussion_r2540363291
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/di/distrobox/package.nix b/pkgs/by-name/di/distrobox/package.nix
> @@ -48,17 +50,26 @@ stdenvNoCC.mkDerivation (finalAttrs: {
> [...]
>  
> -  meta = with lib; {
> +  passthru = {
> +    updateScript = nix-update-script { };
> +    tests.version = testers.testVersion {
> +      package = finalAttrs.finalPackage;
> +      command = "${finalAttrs.meta.mainProgram} --version";
> +      version = "${finalAttrs.version}";

```suggestion
```

These are the defaults already, and btw `"${x}"` is generally just `x`, with rare exception:

https://github.com/NixOS/nixpkgs/blob/28e859cf32aff1abe82537841c163034ab0fc84c/pkgs/build-support/testers/default.nix#L104-L105
