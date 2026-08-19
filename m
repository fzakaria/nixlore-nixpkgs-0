From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] himalaya: 2.0.0 -> 2.1.0
Date: Wed, 19 Aug 2026 16:04:09 +0000
Message-ID: <553426.rc3814653295@nixpkgs.nixlore.dev>
In-Reply-To: <553426.patch.4651ef36a46c@nixpkgs.nixlore.dev>
References: <553426@nixpkgs.nixlore.dev> <553426.patch.4651ef36a46c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553426#discussion_r3814653295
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

does changing pname really change the executable name ? else I recommend to keep the hardcoded version. or should it refer to `exe` ?
