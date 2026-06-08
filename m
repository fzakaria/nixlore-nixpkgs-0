From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prototools: init at 0.2.0
Date: Mon, 08 Jun 2026 22:02:42 +0000
Message-ID: <525997.rc3376616253@nixpkgs.nixlore.dev>
In-Reply-To: <525997.patch.d5a18920720a@nixpkgs.nixlore.dev>
References: <525997@nixpkgs.nixlore.dev> <525997.patch.d5a18920720a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525997#discussion_r3376616253
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/protoscan/default.nix b/pkgs/development/python-modules/protoscan/default.nix
> @@ -0,0 +1,65 @@
> [...]
> +  postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
> +    installShellCompletion --cmd protoscan \
> +      --bash <(_PROTOSCAN_COMPLETE=bash_source $out/bin/protoscan) \
> +      --zsh  <(_PROTOSCAN_COMPLETE=zsh_source  $out/bin/protoscan) \
> +      --fish <(_PROTOSCAN_COMPLETE=fish_source $out/bin/protoscan)
> +    # protoscan-gen-man calls mkdir(parents=True) internally; no mkdir needed.
> +    $out/bin/protoscan-gen-man $out/share/man/man1
> +  '';

Generating shell completions and man pages by executing freshly-built binaries during the build can introduce reproducibility issues if output embeds timestamps/locales (man page generators commonly do). If `protoscan-gen-man` or Click completion output is not already deterministic, consider enforcing reproducibility via environment (e.g., `SOURCE_DATE_EPOCH`, `LC_ALL=C`, `TZ=UTC`) or switching to installing pre-generated artifacts from the source release.
