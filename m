From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prettier: Use `wrapProgram` for plugins
Date: Sat, 13 Sep 2025 10:52:01 +0000
Message-ID: <442463.rc2346367621@nixpkgs.nixlore.dev>
In-Reply-To: <442463.patch.6236e8b1d158@nixpkgs.nixlore.dev>
References: <442463@nixpkgs.nixlore.dev> <442463.patch.6236e8b1d158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442463#discussion_r2346367621
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/prettier/package.nix b/pkgs/by-name/pr/prettier/package.nix
> @@ -6,7 +40,119 @@
> [...]
> +        plugin:
> +        let
> +          path = "${pluginDir}/package.json";
> +          file =
> +            if builtins.pathExists path then
> +              builtins.readFile path
> +            else
> +              throw ''${plugin.packageName}: does not provide package.json at "${path}"'';

This check is unnecessary - `fromJSON` will fail if the file does not exist.
