From: "mourogurt" <mourogurt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libxcrypt: fix build/host platform cross-compilation
Date: Tue, 13 Jan 2026 11:23:25 +0000
Message-ID: <479317.rc2685977901@nixpkgs.nixlore.dev>
In-Reply-To: <479317.rc2684884989@nixpkgs.nixlore.dev>
References: <479317@nixpkgs.nixlore.dev> <479317.rc2684884989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479317#discussion_r2685977901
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

```
nixpkgs = {
    buildPlatform = {
      gcc.arch = "x86-64";
      system = "x86_64-linux";
    };
    hostPlatform = {
      gcc.arch = "znver2";
      system = "x86_64-linux";
    };
    ...
};
nix.settings.system-features = [ "gccarch-x86-64" "gccarch-znver2" ];
```

There were also some issues in different configuration.
1. The meson hook will fail with error if only setting system to the “x86_64-linux” for the buildPlatform with:
```
error: mesonEmulatorHook may only be added to nativeBuildInputs when the target binaries can't be executed; however you are attempting to use it in a situation where x86_64-unknown-linux-gnu can execute x86_64-unknown-linux-gnu. Consider only adding mesonEmulatorHook according to a conditional based canExecute in your package expression.
```

2. If the buildPlatform has not been specified at all, then the nix will use hostPlatform as a build one (not the current system) resulting in illegal instructions.

Maybe this information can be useful.
