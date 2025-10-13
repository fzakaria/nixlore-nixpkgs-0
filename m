From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] code: init at 0.2.188
Date: Mon, 13 Oct 2025 00:11:25 +0000
Message-ID: <451398.rc2425025572@nixpkgs.nixlore.dev>
In-Reply-To: <451398.rc2424810703@nixpkgs.nixlore.dev>
References: <451398@nixpkgs.nixlore.dev> <451398.rc2424810703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451398#discussion_r2425025572
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/code/package.nix b/pkgs/by-name/co/code/package.nix
> @@ -0,0 +1,62 @@
> [...]
> +    "--skip=unified_exec::tests::multi_unified_exec_sessions"
> +    "--skip=unified_exec::tests::reusing_completed_session_returns_unknown_session"
> +    "--skip=unified_exec::tests::unified_exec_persists_across_requests_jif"
> +    "--skip=unified_exec::tests::unified_exec_timeouts"
> +  ];
> +
> +  postInstall = ''
> +    ln -s $out/bin/code $out/bin/coder

https://github.com/just-every/code#install--run

> Note: If another tool already provides a `code` command (e.g. VS Code), our CLI is also installed as `coder`. Use `coder` to avoid conflicts.

This package also has a lower priority to ensure the `code` from `vscode` and friends will be used in case of conflicts.
