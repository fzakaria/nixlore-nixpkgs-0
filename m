From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] talosctl: Add withQemu parameter
Date: Fri, 14 Aug 2026 19:39:47 +0000
Message-ID: <547188.rc3786664391@nixpkgs.nixlore.dev>
In-Reply-To: <547188.patch.7d3368be55d2@nixpkgs.nixlore.dev>
References: <547188@nixpkgs.nixlore.dev> <547188.patch.7d3368be55d2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547188#discussion_r3786664391
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ta/talosctl/package.nix b/pkgs/by-name/ta/talosctl/package.nix
> @@ -33,14 +41,22 @@ buildGoModule (finalAttrs: {
> [...]
> -  postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
> -    installShellCompletion --cmd talosctl \
> -      --bash <($out/bin/talosctl completion bash) \
> -      --fish <($out/bin/talosctl completion fish) \
> -      --zsh <($out/bin/talosctl completion zsh)
> -  '';
> +  postInstall =
> +    if stdenv.buildPlatform.canExecute stdenv.hostPlatform then

why use `if` instead of `optionalString`?
