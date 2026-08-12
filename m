From: "coolcuber" <coolcuber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ortie: init at 2.1.0
Date: Wed, 12 Aug 2026 23:04:39 +0000
Message-ID: <551635.rc3771002167@nixpkgs.nixlore.dev>
In-Reply-To: <551635.rc3770843466@nixpkgs.nixlore.dev>
References: <551635@nixpkgs.nixlore.dev> <551635.rc3770843466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551635#discussion_r3771002167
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

Thanks for the explanation, that makes a lot of sense.  The only other thing I would say is that you could avoid having to emulate by using a pattern similar to [this one](https://github.com/NixOS/nixpkgs/blob/6b2e3a05c324d501dcba2435e24cca9c9193d28e/pkgs/by-name/wi/witness/package.nix#L45-L58).  Another advantage of that approach is that you can still cross-compile to targets that you can't emulate.  I'm not committed to this being so much better that it's a blocking change request, but I think you should consider it.
