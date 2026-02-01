From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] eden: init at 0.1.1
Date: Sun, 01 Feb 2026 21:16:43 +0000
Message-ID: <485097.rc2751969931@nixpkgs.nixlore.dev>
In-Reply-To: <485097.rc2751430066@nixpkgs.nixlore.dev>
References: <485097@nixpkgs.nixlore.dev> <485097.rc2751430066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485097#discussion_r2751969931
X-GitHub-Login: marcin-serwin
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

Renamed it to `mcl-cpp-utility-lib` analogously to the [repology naming](https://repology.org/project/mcl-c%2B%2B-utility-lib/versions).

> I'd even argue that since this is a fork of an already rather niche library, it might even be better to hide it from the nixpkgs namespace entirely and have it as a private dependency of eden instead.

It is currently shared between Dynarmic and Eden, though there are [plans to drop it](https://git.eden-emu.dev/eden-emu/eden/issues/3373) from the latter.
