From: "Qubasa" <Qubasa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] (Draft) NixOS vars
Date: Fri, 21 Aug 2026 13:51:28 +0000
Message-ID: <547171.rc3830746381@nixpkgs.nixlore.dev>
In-Reply-To: <547171.rc3820930298@nixpkgs.nixlore.dev>
References: <547171@nixpkgs.nixlore.dev> <547171.rc3820930298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547171#discussion_r3830746381
X-GitHub-Login: Qubasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nixos-secrets/src/nixos_secrets/eval.py b/pkgs/by-name/ni/nixos-secrets/src/nixos_secrets/eval.py
> @@ -0,0 +1,81 @@
> [...]
> +    jsonify_source = f.read()
> +
> +
> +def evaluate_config(args: SecretsArgs) -> SecretsConfig:
> +    return SecretsConfig.from_jsom(evaluate_config_raw(args))
> +
> +
> +def evaluate_config_raw(args: SecretsArgs) -> Any:

So this is partly correct, as long as `nixos-vars` is executed inside the git repo, then yes - the backend can implement the git root detection themselves. But if nixos-vars is executed outside the repo with `-f <somepath>` then the backend doesn't have enough information to execute git root detection. One example how this could look like is:  `NIXOS_SECRETS_CONFIG_FILE = args.file.resolve() ` for `-f` and `NIXOS_SECRETS_FLAKE = args.flake` for `-F`
