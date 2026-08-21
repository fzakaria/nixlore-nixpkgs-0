From: "prescientmoon" <prescientmoon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] (Draft) NixOS vars
Date: Fri, 21 Aug 2026 13:23:41 +0000
Message-ID: <547171.rc3830523774@nixpkgs.nixlore.dev>
In-Reply-To: <547171.rc3821182006@nixpkgs.nixlore.dev>
References: <547171@nixpkgs.nixlore.dev> <547171.rc3821182006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547171#discussion_r3830523774
X-GitHub-Login: prescientmoon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nixos-secrets/src/nixos_secrets/cli.py b/pkgs/by-name/ni/nixos-secrets/src/nixos_secrets/cli.py
> @@ -0,0 +1,131 @@
> [...]
> +
> +    args = parser.parse_args()
> +    args = SecretsArgs.from_dict(vars(args))
> +
> +    try:
> +        config = evaluate_config(args)
> +        if args.command == "evaluate":
> +            print(config)

Yeah, `evaluate` is not meant for end-user usage, and is hidden from the help menu (well, not fully, but that's more of an argparse issue...). The command is only there for debugging purposes really... Do you think we should fully remove it?
