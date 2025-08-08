From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] cp2k: 2025.1 -> 2025.2, switch to CMake build
Date: Fri, 08 Aug 2025 07:56:59 +0000
Message-ID: <429106.rc2262218121@nixpkgs.nixlore.dev>
In-Reply-To: <429106.patch.dc215d0d4bf1@nixpkgs.nixlore.dev>
References: <429106@nixpkgs.nixlore.dev> <429106.patch.dc215d0d4bf1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429106#discussion_r2262218121
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/chemistry/cp2k/default.nix b/pkgs/applications/science/chemistry/cp2k/default.nix
> @@ -0,0 +1,219 @@
> [...]
> +  postInstall = ''
> +    mkdir -p $out/share/cp2k
> +    cp -r ../data/* $out/share/cp2k
> +
> +    for i in $out/bin/*; do
> +      wrapProgram $i \
> +        --set-default CP2K_DATA_DIR $out/share/cp2k \
> +        --set OMP_NUM_THREADS 1

```suggestion
        --set-default OMP_NUM_THREADS 1
```
