From: "maevii" <maevii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] paqet: init at 1.0.0-alpha.13
Date: Fri, 06 Feb 2026 15:10:56 +0000
Message-ID: <487000.rc2774637798@nixpkgs.nixlore.dev>
In-Reply-To: <487000.patch.30247bdf3d44@nixpkgs.nixlore.dev>
References: <487000@nixpkgs.nixlore.dev> <487000.patch.30247bdf3d44@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487000#discussion_r2774637798
X-GitHub-Login: maevii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pa/paqet/package.nix b/pkgs/by-name/pa/paqet/package.nix
> @@ -0,0 +1,41 @@
> [...]
> +    if [ "1" = "${if stdenv.buildPlatform.canExecute stdenv.hostPlatform then "1" else "0"}" ]; then
> +      installShellCompletion --cmd ${pname} \
> +        --bash <($out/bin/${pname} completion bash) \
> +        --fish <($out/bin/${pname} completion fish) \
> +        --zsh  <($out/bin/${pname} completion zsh)
> +    fi
> +  '';
> +

```suggestion

  passthru.updateScript = nix-update-script { extraArgs = [ "--version=unstable" ]; };

```
So you don't need to manually make update PRs, see https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#automatic-package-updates
