From: "Qubasa" <Qubasa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] (Draft) NixOS vars
Date: Thu, 20 Aug 2026 11:39:40 +0000
Message-ID: <547171.rc3821173828@nixpkgs.nixlore.dev>
In-Reply-To: <547171.patch.15105385bc2e@nixpkgs.nixlore.dev>
References: <547171@nixpkgs.nixlore.dev> <547171.patch.15105385bc2e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547171#discussion_r3821173828
X-GitHub-Login: Qubasa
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

the data given to the prompt backend is not enough to uniquely identify a prompt, so any non-interactive caller (like a unit test) which wants to automatically give an answer cannot do so. The fix would be to also give `prompt.name`  as an argument
