From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] dell-bios-fan-control: init package at 0-unstable-2022-01-19 and init module
Date: Sat, 29 Nov 2025 02:23:01 +0000
Message-ID: <465772.rc2572735820@nixpkgs.nixlore.dev>
In-Reply-To: <465772.patch.7324322b6f0a@nixpkgs.nixlore.dev>
References: <465772@nixpkgs.nixlore.dev> <465772.patch.7324322b6f0a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465772#discussion_r2572735820
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/de/dell-bios-fan-control/package.nix b/pkgs/by-name/de/dell-bios-fan-control/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +
> +  src = fetchgit {
> +    url = "https://github.com/TomFreudenberg/dell-bios-fan-control.git";
> +    rev = "27006106595bccd6c309da4d1499f93d38903f9a";
> +    hash = "sha256-3ihzvwL86c9VJDfGpbWpkOwZ7qU0E5U2UuOeCwPMR1s=";
> +  };
> +
> +  buildPhase = ''make'';

```
  buildPhase = ''
    runHook preBuild

    make

    runHook postBuild
  '';
```

You need to make sure pre/post phases are called.
