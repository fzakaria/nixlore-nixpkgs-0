From: "MiniHarinn" <MiniHarinn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocm-cli: init at 0.42.0
Date: Sun, 24 May 2026 04:54:15 +0000
Message-ID: <523457.rc3293918370@nixpkgs.nixlore.dev>
In-Reply-To: <523457.rc3293917717@nixpkgs.nixlore.dev>
References: <523457@nixpkgs.nixlore.dev> <523457.rc3293917717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523457#discussion_r3293918370
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/oc/ocm-cli/package.nix b/pkgs/by-name/oc/ocm-cli/package.nix
> @@ -0,0 +1,62 @@
> [...]
> +  postInstall = ''
> +    installShellCompletion --cmd ocm \
> +      --bash <($out/bin/ocm completion bash) \
> +      --zsh <($out/bin/ocm completion zsh) \
> +      --fish <($out/bin/ocm completion fish)
> +  '';
> +
> +  meta = with lib; {

Please avoid `with lib;` pattern. Append `lib.` in front of what you need instead.
