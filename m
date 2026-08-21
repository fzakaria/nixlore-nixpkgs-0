From: "prescientmoon" <prescientmoon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] (Draft) NixOS vars
Date: Fri, 21 Aug 2026 13:19:05 +0000
Message-ID: <547171.rc3830492838@nixpkgs.nixlore.dev>
In-Reply-To: <547171.rc3820930298@nixpkgs.nixlore.dev>
References: <547171@nixpkgs.nixlore.dev> <547171.rc3820930298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547171#discussion_r3830492838
X-GitHub-Login: prescientmoon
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

Hmm, I think git-root detection is outside the scope of the CLI. A backend could do it, but backends aren't limited to storing secrets in-repo (one could perhaps argue they should in principle not do that).
