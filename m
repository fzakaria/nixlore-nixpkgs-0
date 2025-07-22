From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ci/treefmt: add markdown-code-runner
Date: Tue, 22 Jul 2025 15:43:02 +0000
Message-ID: <427460.rc2222999721@nixpkgs.nixlore.dev>
In-Reply-To: <427460.patch.a7b3b2584a7b@nixpkgs.nixlore.dev>
References: <427460@nixpkgs.nixlore.dev> <427460.patch.a7b3b2584a7b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427460#discussion_r2222999721
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/default.nix b/ci/default.nix
> @@ -75,6 +75,30 @@ let
> [...]
> +              '';
> +            in
> +            pkgs.writeScriptBin "markdown-code-runner" ''
> +              #!${pkgs.runtimeShell}
> +              for file in "$@"; do
> +                ${pkgs.markdown-code-runner}/bin/mdcr --config=${config} "$file"
> +                ${pkgs.gnused}/bin/sed -i 's/^\s*$//g' "$file"
> +              done

The bash wrapper doesn't handle syntax errors well, yet. It needs to collect exit codes and then exit with 1 at the end if any of the calls failed.
