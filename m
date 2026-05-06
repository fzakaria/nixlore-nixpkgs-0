From: "mrcjkb" <mrcjkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] luaPackages.tomlua: init at 1.1.5
Date: Wed, 06 May 2026 23:42:03 +0000
Message-ID: <516854.rc3198152436@nixpkgs.nixlore.dev>
In-Reply-To: <516854.patch.dd55b9687188@nixpkgs.nixlore.dev>
References: <516854@nixpkgs.nixlore.dev> <516854.patch.dd55b9687188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516854#discussion_r3198152436
X-GitHub-Login: mrcjkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/lua-modules/overrides.nix b/pkgs/development/lua-modules/overrides.nix
> @@ -1240,6 +1240,42 @@ in
> [...]
> +      __structuredAttrs = true;
> +      strictDeps = true;
> +      src = fetchFromGitHub {
> +        owner = "BirdeeHub";
> +        repo = "tomlua";
> +        tag = "v${finalAttrs.version}";
> +        hash = "sha256-kdvMDU6pkB/AEmUKlcKyNLMgWbLC6A4454UnA+WlDkM=";
> +      };

suggestion: Since this is an override, it won't be auto-updated (we don't have a non-generated package set for Lua modules yet).
Perhaps it's still best to put it in the generated packages and then add a minimal override here?
That's what we do for other luarocks packages that need to be built before the `checkPhase` (see the override for `toml-edit`).
