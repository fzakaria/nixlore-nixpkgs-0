From: "prescientmoon" <prescientmoon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] (Draft) NixOS vars
Date: Wed, 26 Aug 2026 14:59:40 +0000
Message-ID: <547171.rc3864078551@nixpkgs.nixlore.dev>
In-Reply-To: <547171.rc3821062507@nixpkgs.nixlore.dev>
References: <547171@nixpkgs.nixlore.dev> <547171.rc3821062507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547171#discussion_r3864078551
X-GitHub-Login: prescientmoon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nixos-secrets/src/nixos_secrets/generate.py b/pkgs/by-name/ni/nixos-secrets/src/nixos_secrets/generate.py
> @@ -0,0 +1,153 @@
> [...]
> +                            "--setenv",
> +                            "prompts",
> +                            prompt_in_dir,
> +                            binary,
> +                        ],
> +                        capture_output=not args.verbose,
> +                        check=True,
> +                        text=True,

The generator should not ask anything of that sort in the first place (it might be run in a sandbox and whatnot!). The generator code should be trusted (otherwise it might produce predetermined secrets already known by a 3rd party and whatnot), so I think this is a non-issue.
