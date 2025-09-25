From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zarf: 0.57.0 -> 0.62.0
Date: Thu, 25 Sep 2025 13:01:55 +0000
Message-ID: <444520.rc2379010141@nixpkgs.nixlore.dev>
In-Reply-To: <444520.patch.e8076041b7ab@nixpkgs.nixlore.dev>
References: <444520@nixpkgs.nixlore.dev> <444520.patch.e8076041b7ab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444520#discussion_r2379010141
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/za/zarf/package.nix b/pkgs/by-name/za/zarf/package.nix
> @@ -43,13 +43,17 @@ buildGoModule rec {
> [...]
> -  postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
> -    export K9S_LOGS_DIR=$(mktemp -d)
> -    installShellCompletion --cmd zarf \
> -      --bash <($out/bin/zarf completion bash) \
> -      --fish <($out/bin/zarf completion fish) \
> -      --zsh  <($out/bin/zarf completion zsh)
> -  '';
> +  # Breaks with sandbox on Darwin because it wants to read /etc/protocols

This could be solved by using libredirect.
