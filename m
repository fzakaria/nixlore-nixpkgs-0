From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] hydra: 0-unstable-2026-03-16 -> 0-unstable-2026-09-09
Date: Fri, 18 Sep 2026 21:08:20 +0000
Message-ID: <563797.rc4050705345@nixpkgs.nixlore.dev>
In-Reply-To: <563797.patch.bbcc151aa797@nixpkgs.nixlore.dev>
References: <563797@nixpkgs.nixlore.dev> <563797.patch.bbcc151aa797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563797#discussion_r4050705345
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hy/hydra/nix-perl.nix b/pkgs/by-name/hy/hydra/nix-perl.nix
> @@ -0,0 +1,70 @@
> [...]
> +    mesonFlags = [
> +      (lib.mesonEnable "tests" finalAttrs.finalPackage.doCheck)
> +    ];
> +
> +    mesonCheckFlags = [ "--print-errorlogs" ];
> +
> +    # `perlPackages.Test2Harness` is marked broken for Darwin
> +    doCheck = !stdenv.hostPlatform.isDarwin;

Hmm, doesn't this still fail eval / abort due to broken on darwin with test2harness in nativeCheckInputs?
