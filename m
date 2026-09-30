From: "delafthi" <delafthi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] crossover: add x86_64-linux support (builds on #545022)
Date: Wed, 30 Sep 2026 22:48:34 +0000
Message-ID: <566996.rc4150058634@nixpkgs.nixlore.dev>
In-Reply-To: <566996.patch.6f1d70d86612@nixpkgs.nixlore.dev>
References: <566996@nixpkgs.nixlore.dev> <566996.patch.6f1d70d86612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566996#discussion_r4150058634
X-GitHub-Login: delafthi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cr/crossover/package.nix b/pkgs/by-name/cr/crossover/package.nix
> @@ -1,73 +1,395 @@
> [...]
> +      inherit updateScript;
> +    };
> +
> +    sourceRoot = ".";
> +
> +    installPhase = ''
> +      mkdir -p $out/Applications
> +      cp -R CrossOver.app $out/Applications/

Since `mainProgram` is defined for both macOS and Linux:

```suggestion
      cp -R CrossOver.app $out/Applications/
      
      mkdir -p $out/bin
      ln -s CrossOver.app/Contents/MacOS/CrossOver $out/bin/crossover
```
