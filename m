From: "maevii" <maevii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bob-nvim: init at 4.1.6
Date: Fri, 12 Dec 2025 16:24:24 +0000
Message-ID: <469880.rc2614842096@nixpkgs.nixlore.dev>
In-Reply-To: <469880.rc2612019125@nixpkgs.nixlore.dev>
References: <469880@nixpkgs.nixlore.dev> <469880.rc2612019125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469880#discussion_r2614842096
X-GitHub-Login: maevii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bo/bob-nvim/package.nix b/pkgs/by-name/bo/bob-nvim/package.nix
> @@ -0,0 +1,41 @@
> [...]
> +
> +  postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
> +    installShellCompletion --cmd bob \
> +      --bash <($out/bin/bob complete bash) \
> +      --fish <($out/bin/bob complete fish) \
> +      --zsh <($out/bin/bob complete zsh) \
> +      --nushell <($out/bin/bob complete nushell)
> +  '';

If I understand it correctly it makes shell completions work even when cross compiling, which I feel like could be useful. This is very much non-blocking though, so feel free to not include it.
