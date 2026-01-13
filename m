From: "mourogurt" <mourogurt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libxcrypt: fix build/host platform cross-compilation
Date: Tue, 13 Jan 2026 12:50:13 +0000
Message-ID: <479317.rc2686283019@nixpkgs.nixlore.dev>
In-Reply-To: <479317.rc2684884989@nixpkgs.nixlore.dev>
References: <479317@nixpkgs.nixlore.dev> <479317.rc2684884989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479317#discussion_r2686283019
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

After setting fixing `system-features` in my config the problem with doCheck seems to be solved, except when I'm checking my current configuration:
```nix
nixpkgs.hostPlatform = {
    gcc.arch = "znver2";
    system = "x86_64-linux";
  };
nixpkgs.buildPlatform = {
      gcc.arch = "x86-64";
      system = "x86_64-linux";
};
nix.settings.system-features = [
    "gccarch-x86-64"
    "gccarch-znver2"
  ];
```

```bash
~/p/nixos-configuration (optimized-build)> nix eval .#nixosConfigurations.desktop.pkgs.libxcrypt.doCheck
false
```

When it's should be true (can run znver2 executables).

Using unstable branch of nixpkgs.
