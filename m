From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dms-greeter: init at 1.6.0
Date: Fri, 24 Jul 2026 12:54:26 +0000
Message-ID: <545231.rc3645438442@nixpkgs.nixlore.dev>
In-Reply-To: <545231.patch.bef1d9e91834@nixpkgs.nixlore.dev>
References: <545231@nixpkgs.nixlore.dev> <545231.patch.bef1d9e91834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545231#discussion_r3645438442
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dm/dms-greeter/package.nix b/pkgs/by-name/dm/dms-greeter/package.nix
> @@ -0,0 +1,76 @@
> [...]
> +  postInstall = ''
> +    installShellCompletion --cmd dms-greeter \
> +      --bash <($out/bin/dms-greeter completion bash) \
> +      --fish <($out/bin/dms-greeter completion fish) \
> +      --zsh <($out/bin/dms-greeter completion zsh)
> +  '';
> +
> +  meta = {

This package ships an `update.sh`, but the derivation doesn’t expose it via `passthru.updateScript`. Adding it makes `nix-update`/bulk update tooling discover the updater consistently with other by-name packages.
