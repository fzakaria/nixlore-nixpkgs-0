From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] musializer: init at alpha2
Date: Fri, 08 Aug 2025 21:30:59 +0000
Message-ID: <431986.rc2264019463@nixpkgs.nixlore.dev>
In-Reply-To: <431986.patch.558611a52d2c@nixpkgs.nixlore.dev>
References: <431986@nixpkgs.nixlore.dev> <431986.patch.558611a52d2c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431986#discussion_r2264019463
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mu/musializer/package.nix b/pkgs/by-name/mu/musializer/package.nix
> @@ -0,0 +1,87 @@
> [...]
> +  buildInputs = xorgDeps;
> +
> +  NIX_CFLAGS_COMPILE = "-D_GNU_SOURCE"; # Ensure `ppoll` is available
> +
> +  buildPhase = ''
> +    runHook preBuild
> +
> +    gcc --output nob nob.c

```suggestion
    $CC --output nob nob.c
```
wondering if this should not be configure phase, since it is compiling the builder script :thinking:
