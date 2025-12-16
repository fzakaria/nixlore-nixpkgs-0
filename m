From: "Gskartwii" <Gskartwii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] minimal-bootstrap: add static packages
Date: Tue, 16 Dec 2025 08:59:25 +0000
Message-ID: <459002.rc2622388511@nixpkgs.nixlore.dev>
In-Reply-To: <459002.patch.62d8287bcf14@nixpkgs.nixlore.dev>
References: <459002@nixpkgs.nixlore.dev> <459002.patch.62d8287bcf14@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459002#discussion_r2622388511
X-GitHub-Login: Gskartwii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/minimal-bootstrap/python/default.nix b/pkgs/os-specific/linux/minimal-bootstrap/python/default.nix
> @@ -0,0 +1,97 @@
> [...]
> +    # Patch
> +    ${lib.concatMapStringsSep "\n" (f: "patch -Np1 -i ${f}") patches}
> +
> +    # Configure
> +    export CC=musl-gcc
> +    export C_INCLUDE_PATH="${zlib}/include"
> +    export LIBRARY_PATH="${zlib}/lib"
> +    export LD_LIBRARY_PATH="$LIBRARY_PATH"

For reasons I don't completely understand, this build fails on x86_64 in the install phase, because Python fails to load zlib at runtime (via `import zlib`). Luckily I had seen this issue earlier, and it turns out that the following added line seems to fix it:
```bash
export LDFLAGS="-Wl,-rpath,${zlib}/lib -L${zlib}/lib"
```
