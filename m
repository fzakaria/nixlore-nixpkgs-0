From: "colonelpanic8" <colonelpanic8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] t3code: init at 0.0.15
Date: Thu, 02 Apr 2026 11:52:27 +0000
Message-ID: <497465.rc3027591927@nixpkgs.nixlore.dev>
In-Reply-To: <497465.rc3026028389@nixpkgs.nixlore.dev>
References: <497465@nixpkgs.nixlore.dev> <497465.rc3026028389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497465#discussion_r3027591927
X-GitHub-Login: colonelpanic8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/t3/t3code/package.nix b/pkgs/by-name/t3/t3code/package.nix
> @@ -0,0 +1,249 @@
> [...]
> +      license = lib.licenses.mit;
> +      maintainers = with lib.maintainers; [
> +        imalison
> +        qweered
> +      ];
> +      mainProgram = "t3code";
> +      # Bun's vendored node_modules tree is currently only reproducible here.
> +      platforms = [ "x86_64-linux" ];

Right, the platform restriction was the wrong fix. I replaced it with a cross-platform Bun vendoring setup instead: `bun install --cpu="*" --os="*"`, then canonicalize the `.bun` store and normalize the generated `.bin` symlinks before vendoring the workspace `node_modules` directories. `meta.platforms` now inherits from `nodejs.meta` again, and `nix build -L .#t3code` succeeds locally with that setup.
