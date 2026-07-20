From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] devShell interface
Date: Mon, 20 Jul 2026 16:50:55 +0000
Message-ID: <509697.rc3615988450@nixpkgs.nixlore.dev>
In-Reply-To: <509697.patch.8cc707845c86@nixpkgs.nixlore.dev>
References: <509697@nixpkgs.nixlore.dev> <509697.patch.8cc707845c86@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509697#discussion_r3615988450
X-GitHub-Login: roberth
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

Considering it's a bash-dialect file, we should rename it to something like `shell-setup.bash`.
The JSON is also all about bash, so `shell-setup.bash.json` would make sense too.
