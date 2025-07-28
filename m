From: "he-la" <he-la@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] codex: 0.4.0 -> 0.10.0
Date: Mon, 28 Jul 2025 22:16:51 +0000
Message-ID: <428916.rc2237956196@nixpkgs.nixlore.dev>
In-Reply-To: <428916.rc2234147918@nixpkgs.nixlore.dev>
References: <428916@nixpkgs.nixlore.dev> <428916.rc2234147918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428916#discussion_r2237956196
X-GitHub-Login: he-la
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/codex/package.nix b/pkgs/by-name/co/codex/package.nix
> @@ -6,37 +6,73 @@
> [...]
>    openssl,
>    versionCheckHook,
> +  stdenv,
> +  installShellFiles,
> +  installShellCompletions ? stdenv.buildPlatform.canExecute stdenv.hostPlatform,
> +  git,
> +  makeWrapper,
> +  python3,

`codex` tries to call into python3 when you run `codex login`, and fails with `os error 2` if python is not on the path. I confirmed this by running `strace -f` and added python accordingly.
