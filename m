From: "seh" <seh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nushell: cleanup, skip failing test on darwin
Date: Wed, 15 Apr 2026 20:31:39 +0000
Message-ID: <486297.rc3089188802@nixpkgs.nixlore.dev>
In-Reply-To: <486297.patch.2b7b8f66a80a@nixpkgs.nixlore.dev>
References: <486297@nixpkgs.nixlore.dev> <486297.patch.2b7b8f66a80a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486297#discussion_r3089188802
X-GitHub-Login: seh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/nu/nushell/package.nix b/pkgs/by-name/nu/nushell/package.nix
> @@ -61,37 +58,47 @@ rustPlatform.buildRustPackage {
> [...]
> +        "plugins::config::some"
> +        "plugins::stress_internals::test_exit_early_local_socket"
> +        "plugins::stress_internals::test_failing_local_socket_fallback"
> +        "plugins::stress_internals::test_local_socket"
> +
> +        # Error:   × I/O error: Operation not permitted (os error 1)
> +        "shell::environment::env::path_is_a_list_in_repl"
> +      ];

Now I'm seeing `shell::environment::env::env_shlvl_in_exec_repl` fail with version 0.112.1 as well, falling prey to the same "Operation not permitted" complaint.
