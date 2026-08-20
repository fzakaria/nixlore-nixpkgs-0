From: "Qubasa" <Qubasa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] (Draft) NixOS vars
Date: Thu, 20 Aug 2026 11:22:54 +0000
Message-ID: <547171.rc3821062507@nixpkgs.nixlore.dev>
In-Reply-To: <547171.patch.15105385bc2e@nixpkgs.nixlore.dev>
References: <547171@nixpkgs.nixlore.dev> <547171.patch.15105385bc2e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547171#discussion_r3821062507
X-GitHub-Login: Qubasa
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

generators capture the script's stdout and stderr but leaves stdin. So if the script (like ssh asking to confirm a host key) asks a question, the question is swallowed by the capture while the program is waiting for input. It looks like it's frozen.
