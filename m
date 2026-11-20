From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ament-cmake: init at 2.9.0, python3Packages.ament-index-python: init at 1.14.0, ament-lint: init at 0.21.0
Date: Fri, 20 Nov 2026 16:22:15 +0000
Message-ID: <517456.rc4644880452@nixpkgs.nixlore.dev>
In-Reply-To: <517456.patch.b506b5e1477a@nixpkgs.nixlore.dev>
References: <517456@nixpkgs.nixlore.dev> <517456.patch.b506b5e1477a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517456#discussion_r4644880452
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/am/ament-cmake-auto/package.nix b/pkgs/by-name/am/ament-cmake-auto/package.nix
> @@ -0,0 +1,59 @@
> [...]
> +  ament-cmake-target-dependencies,
> +  ament-cmake-test,
> +  ament-cmake-version,
> +}:
> +
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "ament-cmake-auto";
> +  inherit (ament-cmake-core) version src nativeBuildInputs;

As repetitive as it may be, I think it's probably better to not use `inherit` here and specify `version` and `src` individually for each package. If you want to make mass updates a little easier, I think the right way to do this at the moment is to create a new team, or to switch to `fetchurl` and use a `mirror://` pseudo-URL? Would definitely like a second opinion for this.

`nativeBuildInputs` here is technically not defined by how it relates to `ament-cmake-core`, it just happens to have the same ones. It should also be split out.
