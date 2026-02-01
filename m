From: "manuelVo" <manuelVo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] eden: init at 0.1.1
Date: Sun, 01 Feb 2026 15:39:29 +0000
Message-ID: <485097.rc2751430066@nixpkgs.nixlore.dev>
In-Reply-To: <485097.patch.36371ef373c0@nixpkgs.nixlore.dev>
References: <485097@nixpkgs.nixlore.dev> <485097.patch.36371ef373c0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485097#discussion_r2751430066
X-GitHub-Login: manuelVo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mc/mcl-cpp-utility-lib/package.nix b/pkgs/by-name/mc/mcl-cpp-utility-lib/package.nix
> @@ -0,0 +1,46 @@
> [...]
> +  fetchFromGitHub,
> +  cmake,
> +  ninja,
> +  fmt,
> +  catch2_3,
> +}:
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "mcl";

There is another package out there called [mcl](https://github.com/herumi/mcl) which seems to be more popular and likely is a dependency for more packages than azahar-emu/mcl. Maybe it would be worthwile to give this a more specific name (for example azahar-mcl) to leave `mcl` open for the more popular package, should it be added some day.

I'd even argue that since this is a fork of an already rather niche library, it might even be better to hide it from the nixpkgs namespace entirely and have it as a private dependency of eden instead.
