From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ament-cmake: init at 2.9.0, python3Packages.ament-index-python: init at 1.14.0, ament-lint: init at 0.21.0
Date: Fri, 20 Nov 2026 22:24:32 +0000
Message-ID: <517456.rc4648390225@nixpkgs.nixlore.dev>
In-Reply-To: <517456.rc4644880452@nixpkgs.nixlore.dev>
References: <517456@nixpkgs.nixlore.dev> <517456.rc4644880452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517456#discussion_r4648390225
X-GitHub-Login: Scrumplex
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

I think there is a lot of prior art for this in nixpkgs. It should just be considered that all packages inheriting other package's version and src should also provide a updateScript attribute that stops r-ryantm from trying to update these.
