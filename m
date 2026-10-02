From: "shymega" <shymega@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] crossover: add x86_64-linux support (builds on #545022)
Date: Fri, 02 Oct 2026 21:04:42 +0000
Message-ID: <566996.rc4169828519@nixpkgs.nixlore.dev>
In-Reply-To: <566996.rc4150114483@nixpkgs.nixlore.dev>
References: <566996@nixpkgs.nixlore.dev> <566996.rc4150114483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566996#discussion_r4169828519
X-GitHub-Login: shymega
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cr/crossover/package.nix b/pkgs/by-name/cr/crossover/package.nix
> @@ -1,73 +1,395 @@
> [...]
> +            pythonEnv
> +            openssl.bin
> +            gzip
> +            perl
> +            xdg-utils
> +          ]
> +        }"
> +        --prefix GST_PLUGIN_SYSTEM_PATH_1_0 : "${lib.concatStringsSep ":" gstPluginDirs32}"

Kept `--prefix`, intentionally — matches `wrapGAppsHook3`'s own convention for this variable, and upstream Wine's wrapper does the same (`pkgs/applications/emulators/wine/base.nix`). Added a comment above the line explaining this.
