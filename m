From: "shymega" <shymega@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] crossover: add x86_64-linux support (builds on #545022)
Date: Fri, 02 Oct 2026 21:04:37 +0000
Message-ID: <566996.rc4169827857@nixpkgs.nixlore.dev>
In-Reply-To: <566996.rc4150058634@nixpkgs.nixlore.dev>
References: <566996@nixpkgs.nixlore.dev> <566996.rc4150058634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566996#discussion_r4169827857
X-GitHub-Login: shymega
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

Done — added a `$out/bin/crossover` symlink so `mainProgram` resolves on Darwin too. Used an absolute path (`$out/Applications/CrossOver.app/Contents/MacOS/CrossOver`) rather than the relative one from the suggestion, since a relative target from `$out/bin/crossover` would need to be `../Applications/CrossOver.app/...` to resolve.
