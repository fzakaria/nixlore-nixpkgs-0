From: "maevii" <maevii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] paqet: init at 1.0.0-alpha.13
Date: Fri, 06 Feb 2026 15:15:58 +0000
Message-ID: <487000.rc2774659249@nixpkgs.nixlore.dev>
In-Reply-To: <487000.patch.30247bdf3d44@nixpkgs.nixlore.dev>
References: <487000@nixpkgs.nixlore.dev> <487000.patch.30247bdf3d44@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487000#discussion_r2774659249
X-GitHub-Login: maevii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pa/paqet/package.nix b/pkgs/by-name/pa/paqet/package.nix
> @@ -0,0 +1,41 @@
> [...]
> +
> +    if [ "1" = "${if stdenv.buildPlatform.canExecute stdenv.hostPlatform then "1" else "0"}" ]; then
> +      installShellCompletion --cmd ${pname} \
> +        --bash <($out/bin/${pname} completion bash) \
> +        --fish <($out/bin/${pname} completion fish) \
> +        --zsh  <($out/bin/${pname} completion zsh)
> +    fi
> +  '';

```suggestion
  postInstall = ''
    mv $out/bin/cmd $out/bin/paqet
  '' + lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
    installShellCompletion --cmd paqet \
      --bash <($out/bin/paqet completion bash) \
      --fish <($out/bin/paqet completion fish) \
      --zsh  <($out/bin/paqet completion zsh)
  '';
```
No need to overcomplicate things, plus #277994
