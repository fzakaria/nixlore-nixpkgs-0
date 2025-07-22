From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ci/treefmt: add markdown-code-runner
Date: Tue, 22 Jul 2025 19:53:56 +0000
Message-ID: <427460.rc2223703313@nixpkgs.nixlore.dev>
In-Reply-To: <427460.rc2222999721@nixpkgs.nixlore.dev>
References: <427460@nixpkgs.nixlore.dev> <427460.rc2222999721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427460#discussion_r2223703313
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

Will probably just wait for the next pin and drop the wrapper immediately. No need to implement something for a few days.
