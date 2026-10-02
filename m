From: "shymega" <shymega@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] crossover: add x86_64-linux support (builds on #545022)
Date: Fri, 02 Oct 2026 21:04:39 +0000
Message-ID: <566996.rc4169828174@nixpkgs.nixlore.dev>
In-Reply-To: <566996.rc4150066967@nixpkgs.nixlore.dev>
References: <566996@nixpkgs.nixlore.dev> <566996.rc4150066967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566996#discussion_r4169828174
X-GitHub-Login: shymega
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cr/crossover/package.nix b/pkgs/by-name/cr/crossover/package.nix
> @@ -1,73 +1,395 @@
> [...]
> +  # The rpm already ships share/applications/wine.desktop, but that one is
> +  # NoDisplay and just launches whatever .exe you hand it; this is the entry
> +  # for the CrossOver control panel itself.
> +  desktopItem = makeDesktopItem {
> +    name = "crossover";
> +    desktopName = "CrossOver";
> +    comment = "Run your Windows® app on MacOS and Linux";
> +    exec = "crossover";

`desktopItem` is built as its own derivation via `makeDesktopItem`, so `placeholder "out"` inside it would resolve to desktopItem's own store path, not this package's `$out`. Kept the `substituteInPlace` rewrite after copying the desktop file into the final derivation (see the comment just above that line) since that's the only point where the real `$out` is known.
