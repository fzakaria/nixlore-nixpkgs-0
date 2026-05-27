From: "MiniHarinn" <MiniHarinn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocm-cli: init at 0.42.0
Date: Wed, 27 May 2026 11:34:06 +0000
Message-ID: <523457.rc3310554333@nixpkgs.nixlore.dev>
In-Reply-To: <523457.rc3309311528@nixpkgs.nixlore.dev>
References: <523457@nixpkgs.nixlore.dev> <523457.rc3309311528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523457#discussion_r3310554333
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/oc/ocm-cli/package.nix b/pkgs/by-name/oc/ocm-cli/package.nix
> @@ -0,0 +1,62 @@
> [...]
> +
> +  ldflags = [
> +    "-s"
> +    "-w"
> +    "-X github.com/open-component-model/ocm/pkg/version.version=${finalAttrs.version}"
> +  ];
> +
> +  postInstall = ''

I suppose @SuperSandro2000 means something like this:
```
postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
  installShellCompletion --cmd ocm \
    --bash <($out/bin/ocm completion bash) \
    --zsh <($out/bin/ocm completion zsh) \
    --fish <($out/bin/ocm completion fish)
'';
```
