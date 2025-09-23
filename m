From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] egctl: init at 1.5.1
Date: Tue, 23 Sep 2025 18:13:22 +0000
Message-ID: <428636.rc2373105995@nixpkgs.nixlore.dev>
In-Reply-To: <428636.patch.2513c4b74a35@nixpkgs.nixlore.dev>
References: <428636@nixpkgs.nixlore.dev> <428636.patch.2513c4b74a35@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428636#discussion_r2373105995
X-GitHub-Login: SuperSandro2000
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

```suggestion
  postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
    installShellCompletion --cmd egctl \
    	--bash <($out/bin/egctl completion fish) \
    	--fish <($out/bin/egctl completion fish) \
    	--zsh <($out/bin/egctl completion zsh)
  '';
```
