From: "soywod" <soywod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ortie: init at 2.1.0
Date: Wed, 12 Aug 2026 22:42:15 +0000
Message-ID: <551635.rc3770887199@nixpkgs.nixlore.dev>
In-Reply-To: <551635.rc3770843466@nixpkgs.nixlore.dev>
References: <551635@nixpkgs.nixlore.dev> <551635.rc3770843466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551635#discussion_r3770887199
X-GitHub-Login: soywod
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

I believe the only unusual part is the beginning, with WINEPREFIX. Ortie cross-compiles to windows, and to generate manuals and completions script it needs wine to run the binary. Wine does not start when its home is not existing, hence the ugly export. Got inspiration from [this](https://github.com/NixOS/nixpkgs/blob/4bd43617e7a3ce549e33dcb8097b5411eb591dc0/pkgs/by-name/lt/ltspice/ltspice.sh#L15) and [this](https://github.com/NixOS/nixpkgs/blob/4bd43617e7a3ce549e33dcb8097b5411eb591dc0/pkgs/by-name/ex/exactaudiocopy/package.nix#L55). I tested it across multiple tools and it works well. I can indeed add a comment.
