From: "lisanna-dettwyler" <lisanna-dettwyler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] devShell interface
Date: Wed, 09 Sep 2026 19:19:55 +0000
Message-ID: <509697.rc3972157683@nixpkgs.nixlore.dev>
In-Reply-To: <509697.rc3615988450@nixpkgs.nixlore.dev>
References: <509697@nixpkgs.nixlore.dev> <509697.rc3615988450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509697#discussion_r3972157683
X-GitHub-Login: lisanna-dettwyler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/stdenv/stdenv.chapter.md b/doc/stdenv/stdenv.chapter.md
> @@ -1727,6 +1727,22 @@ This may cause problems with code that does advanced stack manipulation, and deb
> [...]
> +{
> +  overlays = [
> +    (final: prev: prev.mkStdenvDevShell.override { shell = "/run/current-system/sw/bin/bash"; })
> +  ];
> +}
> +```
> +
> +To completely customize the development shell of a specific package, you can provide a `mkDevShell` argument to `mkDerivation`. `mkDevShell` should take a single named argument, `drvAttrs`, which will be the value of the final package derivation's `.drvAttrs` attribute. Its primary output should be a directory containing a `./bin/run-shell` executable, which `nix develop` runs to enter the shell, a `./env` file containing text that will be printed by `nix print-dev-env`, and a `./env.json` file containing text that will be printed by `nix print-dev-env --json`. The resulting development shell derivation should have `meta.mainProgram = "run-shell"`.

It might not be though, the way I see it they are completely open-ended and could just as well be in a different shell language because nix doesn't directly consume them. So I like the name that ties them with the command (print-dev-env), rather than the default stdenv bash implementation that someone may or may not be using. I think they should either remain open-ended or be torn out completely, and I think it's a good selling point for this rework.
