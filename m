From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] talosctl: Add withQemu parameter
Date: Sun, 16 Aug 2026 16:49:17 +0000
Message-ID: <547188.rc3792265221@nixpkgs.nixlore.dev>
In-Reply-To: <547188.rc3792202921@nixpkgs.nixlore.dev>
References: <547188@nixpkgs.nixlore.dev> <547188.rc3792202921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547188#discussion_r3792265221
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ta/talosctl/package.nix b/pkgs/by-name/ta/talosctl/package.nix
> @@ -33,14 +41,19 @@ buildGoModule (finalAttrs: {
> [...]
> -  postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
> -    installShellCompletion --cmd talosctl \
> -      --bash <($out/bin/talosctl completion bash) \
> -      --fish <($out/bin/talosctl completion fish) \
> -      --zsh <($out/bin/talosctl completion zsh)
> -  '';
> +  postInstall =
> +    lib.optionalString stdenv.buildPlatform.canExecute stdenv.hostPlatform ''

```suggestion
    lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
```
