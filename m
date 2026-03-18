From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tetro-tui: init at 3.6.1
Date: Wed, 18 Mar 2026 11:17:49 +0000
Message-ID: <493620.rc2952667872@nixpkgs.nixlore.dev>
In-Reply-To: <493620.patch.53b7c86bdad5@nixpkgs.nixlore.dev>
References: <493620@nixpkgs.nixlore.dev> <493620.patch.53b7c86bdad5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493620#discussion_r2952667872
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/te/tetro-tui/package.nix b/pkgs/by-name/te/tetro-tui/package.nix
> @@ -0,0 +1,51 @@
> [...]
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    description = "A cross-platform terminal game where tetrominos fall and stack";
> +    homepage = "https://github.com/Strophox/tetro-tui";
> +    license = lib.licenses.mit;
> +    platforms = lib.platforms.all;

`meta.platforms = lib.platforms.all;` is redundant in most Nixpkgs derivations (omitting `platforms` typically implies no restriction). Consider removing it unless you specifically want to document a deliberate platform decision (e.g., `linux ++ darwin`).
