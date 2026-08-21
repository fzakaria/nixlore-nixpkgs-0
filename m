From: "prescientmoon" <prescientmoon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] (Draft) NixOS vars
Date: Fri, 21 Aug 2026 13:25:12 +0000
Message-ID: <547171.rc3830533601@nixpkgs.nixlore.dev>
In-Reply-To: <547171.rc3821173828@nixpkgs.nixlore.dev>
References: <547171@nixpkgs.nixlore.dev> <547171.rc3821173828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547171#discussion_r3830533601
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

Fair point. I think giving `prompt.name` as an argument is a good idea.

We've since changed it so prompts are scoped per-generator, so we could perhaps also pass the generator name as an argument, making non-interactive use even easier.

The plan is for a non-interactive prompt backend to be added as an example, and for the existing test (and future tests) to use that instead, so this is definitely something I'm going to do.
