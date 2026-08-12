From: "coolcuber" <coolcuber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ortie: init at 2.1.0
Date: Wed, 12 Aug 2026 22:34:44 +0000
Message-ID: <551635.rc3770843466@nixpkgs.nixlore.dev>
In-Reply-To: <551635.patch.df40e64d8773@nixpkgs.nixlore.dev>
References: <551635@nixpkgs.nixlore.dev> <551635.patch.df40e64d8773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551635#discussion_r3770843466
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/or/ortie/package.nix b/pkgs/by-name/or/ortie/package.nix
> @@ -0,0 +1,107 @@
> [...]
> +      installManPage "$out"/share/man/*
> +    ''
> +    + lib.optionalString installShellCompletions ''
> +      installShellCompletion --cmd ortie \
> +        --bash "$out"/share/completions/ortie.bash \
> +        --fish "$out"/share/completions/ortie.fish \
> +        --zsh "$out"/share/completions/_ortie
> +    '';

This isn't required, but it might be nice to add a comment or two explaining the unusual structure of this hook.  Based on other parts of the file, I assume it might have to do with accommodating Windows, but I'm not 100% sure what's going on and, more importantly, why.
