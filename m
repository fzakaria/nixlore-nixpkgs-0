From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] himalaya: 2.0.0 -> 2.1.0
Date: Mon, 07 Sep 2026 16:26:36 +0000
Message-ID: <553426.rc3951397970@nixpkgs.nixlore.dev>
In-Reply-To: <553426.rc3814653295@nixpkgs.nixlore.dev>
References: <553426@nixpkgs.nixlore.dev> <553426.rc3814653295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553426#discussion_r3951397970
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hi/himalaya/package.nix b/pkgs/by-name/hi/himalaya/package.nix
> @@ -14,75 +14,73 @@
> [...]
>        installManPage "$out"/share/man/*
>      ''
>      + lib.optionalString installShellCompletions ''
> -      installShellCompletion --cmd himalaya \
> -        --bash "$out"/share/completions/himalaya.bash \
> -        --fish "$out"/share/completions/himalaya.fish \
> -        --zsh "$out"/share/completions/_himalaya
> +      installShellCompletion --cmd ${finalAttrs.pname} \

is there a case where the executable change name ? hardcoded is simpler to read, fewer lookups/evals. Apart if there is valid concern of the name changing like it can be for some software (to avoid name collisions etc), I would rather see the hardcoded version
