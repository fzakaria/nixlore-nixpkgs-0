From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] ci/pinned: update
Date: Tue, 22 Jul 2025 19:47:19 +0000
Message-ID: <427437.rc2223689063@nixpkgs.nixlore.dev>
In-Reply-To: <427437.rc2223565554@nixpkgs.nixlore.dev>
References: <427437@nixpkgs.nixlore.dev> <427437.rc2223565554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427437#discussion_r2223689063
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/default.nix b/ci/default.nix
> @@ -75,6 +75,30 @@ let
> [...]
> +              config = pkgs.writeText "markdown-code-runner-config" ''
> +                [presets.nixfmt]
> +                language = "nix"
> +                command = ["nixfmt"]
> +              '';
> +            in
> +            pkgs.writeScriptBin "markdown-code-runner" ''
> +              #!${pkgs.runtimeShell}

This is not part of this PR, but of #427460. I likely won't merge this part, but wait on the new release for `markdown-code-runner`, which doesn't require this wrapper.
