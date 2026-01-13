From: "mourogurt" <mourogurt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libxcrypt: fix build/host platform cross-compilation
Date: Tue, 13 Jan 2026 07:52:56 +0000
Message-ID: <479317.rc2685259203@nixpkgs.nixlore.dev>
In-Reply-To: <479317.rc2684884989@nixpkgs.nixlore.dev>
References: <479317@nixpkgs.nixlore.dev> <479317.rc2684884989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479317#discussion_r2685259203
X-GitHub-Login: mourogurt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libxcrypt/default.nix b/pkgs/development/libraries/libxcrypt/default.nix
> @@ -64,7 +64,7 @@ stdenv.mkDerivation (finalAttrs: {
>  
>    enableParallelBuilding = true;
>  
> -  doCheck = true;
> +  doCheck = stdenv.buildPlatform.canExecute stdenv.hostPlatform;

```bash
~/nixos-configuration (optimized-build)> nix eval .#nixosConfigurations.desktop.pkgs.stdenv.buildPlatform.avx2Support
false
~/nixos-configuration (optimized-build)> nix eval .#nixosConfigurations.desktop.pkgs.stdenv.hostPlatform.avx2Support
true
```

To give some information when it's happened: I'm trying to build all my nixos configurations on my server (which is a pretty old machine) with: 
```bash
configs=$(nix flake show --json | jq -r '.nixosConfigurations | keys[]')
...
for config in $configs; do
   nix build --print-out-paths .#nixosConfigurations.$config.config.system.build.toplevel --no-link
   ...
done
```
To make some binary cache and doesn't rebuild on every machine after each update.
Maybe it's somehow would be related to this issue.
