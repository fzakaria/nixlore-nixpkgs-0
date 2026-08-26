From: "prescientmoon" <prescientmoon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] (Draft) NixOS vars
Date: Wed, 26 Aug 2026 14:50:40 +0000
Message-ID: <547171.rc3863996809@nixpkgs.nixlore.dev>
In-Reply-To: <547171.rc3821148209@nixpkgs.nixlore.dev>
References: <547171@nixpkgs.nixlore.dev> <547171.rc3821148209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547171#discussion_r3863996809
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

I tried to implement a fix for this by running `os.system("stty sane")` after the respective command ala [this answer](https://stackoverflow.com/questions/7938402/terminal-in-broken-state-invisible-text-no-echo-after-exit-during-input). Not super familiar with the topic, but I hope this is enough.
