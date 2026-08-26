From: "prescientmoon" <prescientmoon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] (Draft) NixOS vars
Date: Wed, 26 Aug 2026 14:53:37 +0000
Message-ID: <547171.rc3864023722@nixpkgs.nixlore.dev>
In-Reply-To: <547171.rc3821173828@nixpkgs.nixlore.dev>
References: <547171@nixpkgs.nixlore.dev> <547171.rc3821173828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547171#discussion_r3864023722
X-GitHub-Login: prescientmoon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nixos-secrets/src/nixos_secrets/exec.py b/pkgs/by-name/ni/nixos-secrets/src/nixos_secrets/exec.py
> @@ -0,0 +1,308 @@
> [...]
> +
> +def run_prompt(config: SecretsConfig, prompt: SecretsPrompt, out: Path):
> +    backend = config.promptBackends[prompt.backend]
> +    binary = build_binary(backend.script)
> +    try:
> +        env = os.environ.copy()
> +        env["out"] = out
> +        command = [binary, prompt.type, prompt.label]

I have added a non-interactive prompt backend and have passed the additional info to the respective script.
