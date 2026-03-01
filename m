From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tetro-tui: init at 3.6.1
Date: Sun, 01 Mar 2026 13:40:07 +0000
Message-ID: <493620.rc2869063601@nixpkgs.nixlore.dev>
In-Reply-To: <493620.patch.53b7c86bdad5@nixpkgs.nixlore.dev>
References: <493620@nixpkgs.nixlore.dev> <493620.patch.53b7c86bdad5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493620#discussion_r2869063601
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/te/tetro-tui/package.nix b/pkgs/by-name/te/tetro-tui/package.nix
> @@ -0,0 +1,50 @@
> [...]
> +  ];
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    description = "A cross-platform terminal game where tetrominos fall and stack";
> +    homepage = "https://github.com/Strophox/tetro-tui";
> +    license = lib.licenses.mit;

Consider specifying `meta.platforms` to avoid attempting builds on unsupported systems (and to document intended support). For example, if it’s truly cross-platform you can set `platforms = lib.platforms.all;`, otherwise restrict to the platforms you expect to work (e.g. `lib.platforms.linux` / `lib.platforms.unix`).
```suggestion
    license = lib.licenses.mit;
    platforms = lib.platforms.all;
```
