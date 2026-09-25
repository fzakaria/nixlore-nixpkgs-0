From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jetbrains.*: move pkgs to by-name
Date: Fri, 25 Sep 2026 08:24:35 +0000
Message-ID: <564934.c5829307046@nixpkgs.nixlore.dev>
In-Reply-To: <564934@nixpkgs.nixlore.dev>
References: <564934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564934#issuecomment-5829307046
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nixpkgs-vet failures are caused by CI seeing the moved packages as new packages:

> - Attribute `pkgs.rider` is a new package with `strictDeps` unset or set to `false`.
>   Please enable `strictDeps = true;` in pkgs/by-name/ri/rider/package.nix.
>  (https://github.com/NixOS/nixpkgs-vet/wiki/NPV-164)
> - Attribute `pkgs.rider` is a new package with `__structuredAttrs` unset or set to `false`.
>   Please enable `__structuredAttrs = true;` in pkgs/by-name/ri/rider/package.nix.
>  (https://github.com/NixOS/nixpkgs-vet/wiki/NPV-166)
> - Attribute `pkgs.ruby-mine` is a new package with `strictDeps` unset or set to `false`.
>   Please enable `strictDeps = true;` in pkgs/by-name/ru/ruby-mine/package.nix.
>  (https://github.com/NixOS/nixpkgs-vet/wiki/NPV-164)
> - Attribute `pkgs.ruby-mine` is a new package with `__structuredAttrs` unset or set to `false`.
>   Please enable `__structuredAttrs = true;` in pkgs/by-name/ru/ruby-mine/package.nix.
>  (https://github.com/NixOS/nixpkgs-vet/wiki/NPV-166)
> - Attribute `pkgs.rust-rover` is a new package with `strictDeps` unset or set to `false`.
>   Please enable `strictDeps = true;` in pkgs/by-name/ru/rust-rover/package.nix.
>  (https://github.com/NixOS/nixpkgs-vet/wiki/NPV-164)
> - Attribute `pkgs.rust-rover` is a new package with `__structuredAttrs` unset or set to `false`.
>   Please enable `__structuredAttrs = true;` in pkgs/by-name/ru/rust-rover/package.nix.
>  (https://github.com/NixOS/nixpkgs-vet/wiki/NPV-166)
> - Attribute `pkgs.webstorm` is a new package with `strictDeps` unset or set to `false`.
>   Please enable `strictDeps = true;` in pkgs/by-name/we/webstorm/package.nix.
>  (https://github.com/NixOS/nixpkgs-vet/wiki/NPV-164)
> - Attribute `pkgs.webstorm` is a new package with `__structuredAttrs` unset or set to `false`.
>   Please enable `__structuredAttrs = true;` in pkgs/by-name/we/webstorm/package.nix.
>  (https://github.com/NixOS/nixpkgs-vet/wiki/NPV-166)
> This PR introduces additional instances of discouraged patterns as listed above. Please fix them before merging.

Ideally, we'd address `strictDeps` and `__structuredAttrs` before moving them (either here or in another PR), but I appreciate that's opening a can of worms so I won't block on it.
