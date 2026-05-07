From: "BirdeeHub" <BirdeeHub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] luaPackages.tomlua: init at 1.1.5
Date: Thu, 07 May 2026 07:50:44 +0000
Message-ID: <516854.rc3199773418@nixpkgs.nixlore.dev>
In-Reply-To: <516854.rc3198152436@nixpkgs.nixlore.dev>
References: <516854@nixpkgs.nixlore.dev> <516854.rc3198152436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516854#discussion_r3199773418
X-GitHub-Login: BirdeeHub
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

Well, I have at least 4 fields I have to override, and then those depend on the broken implementation of buildLuarocksPackage and become an impediment to improving it.

I would argue that would increase maintainer burden too? It would be at least the same amount of code as I have here. But likely more, because it depends on more.

With it the way it is, as long as toLuaModule and stdenv.mkDerivation doesn't do a major breaking change, it will continue to work. And toLuaModule is VERY unlikely to change as far as I know, but buildLuarocksPackage has several bugs, and fixing it has proven to be very difficult to get a change accepted for. I don't really want to use it.

My submission has an auto update script where it is currently which should run as part of the main nixpkgs update. So, auto updates are not a worry.
