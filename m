From: "austinbutler" <austinbutler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] codex: 0.142.5 -> 0.144.0
Date: Thu, 09 Jul 2026 22:39:41 +0000
Message-ID: <540123.rc3555253287@nixpkgs.nixlore.dev>
In-Reply-To: <540123.patch.51565cb80f9e@nixpkgs.nixlore.dev>
References: <540123@nixpkgs.nixlore.dev> <540123.patch.51565cb80f9e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540123#discussion_r3555253287
X-GitHub-Login: austinbutler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/codex/package.nix b/pkgs/by-name/co/codex/package.nix
> @@ -26,29 +26,35 @@
> [...]
> +  # Match upstream's release build for the codex binary, plus the
> +  # codex-code-mode-host binary required by models with a `tool_mode` of
> +  # `code_mode_only`
>    cargoBuildFlags = [
>      "--package"
>      "codex-cli"
> +    "--package"
> +    "codex-code-mode-host"

https://github.com/openai/codex/commit/77c42a202aa7e89189c1126021dcc054b1795e1d seems to provide some insight and I think possibly confirms this direction.

> Not every Codex distribution currently includes the
`codex-code-mode-host` companion binary. Enabling the process-host
feature should not make code mode unavailable on those surfaces while
packaging support is being completed.
