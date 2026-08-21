From: "prescientmoon" <prescientmoon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] (Draft) NixOS vars
Date: Fri, 21 Aug 2026 13:41:20 +0000
Message-ID: <547171.rc3830660461@nixpkgs.nixlore.dev>
In-Reply-To: <547171.rc3821148209@nixpkgs.nixlore.dev>
References: <547171@nixpkgs.nixlore.dev> <547171.rc3821148209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547171#discussion_r3830660461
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

Hmm, we discussed some related scenarios last meeting and decided we should just document that scripts should not leave the terminal in a bad state. We hadn't really considered the `read` scenario though, so perhaps this is worth revisiting (that is, the python code should take care of restoring the terminal state). 

Since I'm not super familiar with this sort of issue, what would the downfall of such a state be? That is, would the shell restore terminal echo once the CLI exits? Would the things printed by the Python code display correctly still?
