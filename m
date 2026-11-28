From: "ser" <ser@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] wal-g: version update and major refactoring to allow handling of other databases
Date: Sat, 28 Nov 2026 04:26:33 +0000
Message-ID: <497414.rc4725494402@nixpkgs.nixlore.dev>
In-Reply-To: <497414.rc4719734889@nixpkgs.nixlore.dev>
References: <497414@nixpkgs.nixlore.dev> <497414.rc4719734889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497414#discussion_r4725494402
X-GitHub-Login: ser
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wa/wal-g-pg/package.nix b/pkgs/by-name/wa/wal-g-pg/package.nix
> @@ -0,0 +1,120 @@
> [...]
> +      postInstall = ''
> +        mv $out/bin/mysql $out/bin/wal-g-mysql
> +        ${lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
> +          installShellCompletion --cmd wal-g-mysql \
> +            --bash <($out/bin/wal-g-mysql completion bash) \
> +            --zsh <($out/bin/wal-g-mysql completion zsh)
> +        ''}
> +      '';

good idea, deduplicated.
