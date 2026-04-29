From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.nvidiaPackages.production: 595.58.03 -> 595.71.05
Date: Wed, 29 Apr 2026 07:08:49 +0000
Message-ID: <514481.rc3159171443@nixpkgs.nixlore.dev>
In-Reply-To: <514481.patch.6b3ad531894b@nixpkgs.nixlore.dev>
References: <514481@nixpkgs.nixlore.dev> <514481.patch.6b3ad531894b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514481#discussion_r3159171443
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/nvidia-x11/default.nix b/pkgs/os-specific/linux/nvidia-x11/default.nix
> @@ -66,37 +76,33 @@ rec {
> [...]
> -    sha256_64bit = "sha256-jA1Plnt5MsSrVxQnKu6BAzkrCnAskq+lVRdtNiBYKfk=";
> -    sha256_aarch64 = "sha256-hzzIKY1Te8QkCBWR+H5k1FB/HK1UgGhai6cl3wEaPT8=";
> -    openSha256 = "sha256-6LvJyT0cMXGS290Dh8hd9rc+nYZqBzDIlItOFk8S4n8=";
> -    settingsSha256 = "sha256-2vLF5Evl2D6tRQJo0uUyY3tpWqjvJQ0/Rpxan3NOD3c=";
> -    persistencedSha256 = "sha256-AtjM/ml/ngZil8DMYNH+P111ohuk9mWw5t4z7CHjPWw=";
> +    version = "595.71.05";
> +    sha256_64bit = "sha256-XzKloS00dFKTd4ATWkTIhm9eG/OzR/Sim6MboNZWPu8=";
> +    sha256_aarch64 = "sha256-NiA7iWC35JyKQva6H1hjzeNKBek9KyS3mK8G3YRva4I=";

```
$ nix hash to-sri --type sha256 $(curl -s https://download.nvidia.com/XFree86/Linux-aarch64/595.71.05/NVIDIA-Linux-aarch64-595.71.05.run.sha256sum | awk '{print$1}')
sha256-XzKloS00dFKTd4ATWkTIhm9eG/OzR/Sim6MboNZWPu8=

$ nix hash to-sri --type sha256 $(curl -s https://download.nvidia.com/XFree86/Linux-x86_64/595.71.05/NVIDIA-Linux-x86_64-595.71.05.run.sha256sum | awk '{print$1}')
sha256-NiA7iWC35JyKQva6H1hjzeNKBek9KyS3mK8G3YRva4I=
```

```suggestion
    sha256_64bit = "sha256-NiA7iWC35JyKQva6H1hjzeNKBek9KyS3mK8G3YRva4I=";
    sha256_aarch64 = "sha256-XzKloS00dFKTd4ATWkTIhm9eG/OzR/Sim6MboNZWPu8=";
```
