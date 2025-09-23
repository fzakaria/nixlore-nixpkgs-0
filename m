From: "maxbrunet" <maxbrunet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] egctl: init at 1.5.1
Date: Tue, 23 Sep 2025 23:51:49 +0000
Message-ID: <428636.rc2373702993@nixpkgs.nixlore.dev>
In-Reply-To: <428636.rc2373105995@nixpkgs.nixlore.dev>
References: <428636@nixpkgs.nixlore.dev> <428636.rc2373105995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428636#discussion_r2373702993
X-GitHub-Login: maxbrunet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/eg/egctl/package.nix b/pkgs/by-name/eg/egctl/package.nix
> @@ -0,0 +1,61 @@
> [...]
> +  nativeBuildInputs = [ installShellFiles ];
> +
> +  postInstall = ''
> +    $out/bin/egctl completion bash >egctl.bash
> +    $out/bin/egctl completion fish >egctl.fish
> +    $out/bin/egctl completion zsh >egctl.zsh
> +    installShellCompletion egctl.{bash,fish,zsh}
> +  '';

Thank you, ok to add `lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform)`, but `<(cmd)` is a bad pattern imo, it hides the command's return code, then the command can fail silently and the package will build without completions
