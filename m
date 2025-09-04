From: "S0AndS0" <S0AndS0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: NVIDIA version 570.181
Date: Thu, 04 Sep 2025 20:51:06 +0000
Message-ID: <440006.c3255616376@nixpkgs.nixlore.dev>
In-Reply-To: <440006@nixpkgs.nixlore.dev>
References: <440006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/440006#issuecomment-3255616376
X-GitHub-Login: S0AndS0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the rapid response!

`grep`-ing about with `grep -En 'nvidia(-|_)x11' pkgs/**/*.nix` exposed `nvidia_x11_production = nvidiaPackages.production` is attached to `pkgs.linuxPackages`

> eg. `pkgs.linuxPackages.nvidia_x11_production` ⇔ [`nixos-unstable:pkgs/os-specific/linux/nvidia-x11/default.nix`](https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/os-specific/linux/nvidia-x11/default.nix#L74)

Checking the source URLs [`nixos-unstable:pkgs/os-specific/linux/nvidia-x11/generic.nix`](https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/os-specific/linux/nvidia-x11/generic.nix#L160-L161) shows the `us.` sub-domain _should_ be used for downloading `.run` file(s);

```nix
      fetchurl {
        urls =
          if args ? url then
            [ args.url ]
          else
            [
              "https://us.download.nvidia.com/XFree86/Linux-x86_64/${version}/NVIDIA-Linux-x86_64-${version}${pkgSuffix}.run"
              "https://download.nvidia.com/XFree86/Linux-x86_64/${version}/NVIDIA-Linux-x86_64-${version}${pkgSuffix}.run"
            ];
        sha256 = sha256_64bit;
      }
```

And sanity checking via REPL seems to agree with my assumption that the `version` and other things are populated;

```bash
nix repl --no-update-lock-file --no-net --expr '{
  git-nixpkgs = import /home/s0ands0/git/hub/NixOS/nixpkgs { };
}';
```

```nixrepl
:p git-nixpkgs.pkgs.linuxPackages.nvidia_x11_production.src.urls
```

...  So I am kinda at a loss for what can be done because, given what I could find in this here repo, things _should_ download from the `us.` mirror before even trying the non-mirror URL :shrug:
