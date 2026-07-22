From: "markus1189" <markus1189@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] k9s: wrap with kubectl in PATH
Date: Wed, 22 Jul 2026 17:30:10 +0000
Message-ID: <543780.rc3632383293@nixpkgs.nixlore.dev>
In-Reply-To: <543780.patch.ed261f75ee1c@nixpkgs.nixlore.dev>
References: <543780@nixpkgs.nixlore.dev> <543780.patch.ed261f75ee1c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543780#discussion_r3632383293
X-GitHub-Login: markus1189
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/k9/k9s/package.nix b/pkgs/by-name/k9/k9s/package.nix
> @@ -60,6 +65,13 @@ buildGoModule (finalAttrs: {
>        --fish <($out/bin/k9s completion fish) \
>        --zsh <($out/bin/k9s completion zsh)
> 
> +    wrapProgram $out/bin/k9s \
> +      --prefix PATH : "${

While `--prefix` seems common, I'd argue for `--suffix` instead.

By doing that, we do not intentionally shadow a `kubectl` that is already in path
