From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] wal-g: version update and major refactoring to allow handling of other databases
Date: Wed, 20 May 2026 20:12:14 +0000
Message-ID: <497414.rc3276873997@nixpkgs.nixlore.dev>
In-Reply-To: <497414.patch.c0a5becb87dd@nixpkgs.nixlore.dev>
References: <497414@nixpkgs.nixlore.dev> <497414.patch.c0a5becb87dd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497414#discussion_r3276873997
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wa/wal-g-pg/package.nix b/pkgs/by-name/wa/wal-g-pg/package.nix
> @@ -0,0 +1,104 @@
> [...]
> +        ${lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
> +          installShellCompletion --cmd wal-g-pg \
> +            --bash <($out/bin/wal-g-pg completion bash) \
> +            --zsh <($out/bin/wal-g-pg completion zsh)
> +        ''}
> +      '';
> +
> +      meta = {

Can we dedupe this?
