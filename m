From: "mrcjkb" <mrcjkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] luaPackages.tomlua: init at 1.1.5
Date: Thu, 07 May 2026 08:10:26 +0000
Message-ID: <516854.rc3199883789@nixpkgs.nixlore.dev>
In-Reply-To: <516854.rc3198152436@nixpkgs.nixlore.dev>
References: <516854@nixpkgs.nixlore.dev> <516854.rc3198152436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516854#discussion_r3199883789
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

> It would be at least the same amount of code

The amount of boilerplate is not what increases the maintenance burden. It's the segregation of packages and updates.

> but buildLuarocksPackage has several bugs

I do not know of a bug that makes it impossible to use it to package tomlua. We already have luarocks packages that need to be built before the `checkPhase`.

> fixing it has proven to be very difficult to get a change accepted for

We've had that discussion before. I'm not going to engage again here.

> I don't really want to use it.

Again, that's not reason enough. Your contribution has to be maintained by the Lua/Neovim teams, not just you.

> My submission has an auto update script where it is currently which should run as part of the main nixpkgs update. So, auto updates are not a worry.

And those update PRs would be separate from the bulk luaPackages updates, pinging the Lua team (in addition to the bulk update PRs). Why do that if we don't need to?
