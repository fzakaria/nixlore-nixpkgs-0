From: "feathecutie" <feathecutie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] alistral: Add shell completions
Date: Sun, 28 Dec 2025 13:57:34 +0000
Message-ID: <474218.rc2649718174@nixpkgs.nixlore.dev>
In-Reply-To: <474218.rc2649617931@nixpkgs.nixlore.dev>
References: <474218@nixpkgs.nixlore.dev> <474218.rc2649617931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474218#discussion_r2649718174
X-GitHub-Login: feathecutie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/al/alistral/package.nix b/pkgs/by-name/al/alistral/package.nix
> @@ -27,7 +29,11 @@ rustPlatform.buildRustPackage (finalAttrs: {
> [...]
>    nativeBuildInputs = [
>      pkg-config
> -  ];
> +    installShellFiles
> +  ]
> +  # When invoked in postInstall, alistral tries to write logfiles to its config dir on invocation, and fails if it can't find a writable one.
> +  # The config dir falls back to a directory relative to $HOME on both Darwin and Linux, so setting a writable $HOME is enough.
> +  ++ lib.optional (stdenv.buildPlatform.canExecute stdenv.hostPlatform) writableTmpDirAsHomeHook;

Forgot to do this earlier, done now
