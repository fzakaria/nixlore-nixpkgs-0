From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cudaPackages.nvbandwidth: init at 0.9
Date: Thu, 30 Apr 2026 15:30:37 +0000
Message-ID: <514881.rc3169055897@nixpkgs.nixlore.dev>
In-Reply-To: <514881.rc3168978103@nixpkgs.nixlore.dev>
References: <514881@nixpkgs.nixlore.dev> <514881.rc3168978103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514881#discussion_r3169055897
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/nv/nvbandwidth/package.nix b/pkgs/by-name/nv/nvbandwidth/package.nix
> @@ -0,0 +1,100 @@
> [...]
> +      --replace-fail 'file(READ "/etc/os-release" OS_RELEASE_CONTENT)' "" \
> +      --replace-fail \
> +        'if(NOT OS_RELEASE_CONTENT MATCHES "ID=.*fedora|azurelinux")' \
> +        'if(FALSE)'
> +  '';
> +
> +  env = {
> +    NIX_LDFLAGS = toString [

Indeed, removing `autoAddDriverRunpath` does not change the derivation hash, so it was definitely not needed.

If I don't explicitly set ` NIX_LDFLAGS`, I get:
```
[100%] Linking CXX executable nvbandwidth
/nix/store/p2vkw5s89ff1fs2d2rxqxiqil9s0jpcm-binutils-2.46/bin/ld.bfd: cannot find -lnvidia-ml: No such file or directory
/nix/store/p2vkw5s89ff1fs2d2rxqxiqil9s0jpcm-binutils-2.46/bin/ld.bfd: cannot find -lcuda: No such file or directory
collect2: error: ld returned 1 exit status
make[2]: *** [CMakeFiles/nvbandwidth.dir/build.make:279: nvbandwidth] Error 1
make[1]: *** [CMakeFiles/Makefile2:87: CMakeFiles/nvbandwidth.dir/all] Error 2
make: *** [Makefile:91: all] Error 2
```
