From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] hytale-launcher: init at 2026.03.03-a4f6003
Date: Tue, 27 Jan 2026 12:41:06 +0000
Message-ID: <479368.rc2731826676@nixpkgs.nixlore.dev>
In-Reply-To: <479368.rc2731216038@nixpkgs.nixlore.dev>
References: <479368@nixpkgs.nixlore.dev> <479368.rc2731216038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479368#discussion_r2731826676
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hy/hytale-launcher/update.sh b/pkgs/by-name/hy/hytale-launcher/update.sh
> @@ -0,0 +1,45 @@
> +#!/usr/bin/env nix-shell
> +#!nix-shell -I nixpkgs=./. -i bash -p bash curl cacert jq nix nix-prefetch common-updater-scripts

> > I think the main problem is the script is impure. I am not too sure about the policy of impurity in nixpkgs, but I would assume it's a dead against no.
>
> @Eveeifyeve Does it not work for you or can you expand on the script being impure?

I don't think I need to explain this as the manual which I will reference below explains what --pure does:
```
       •  --pure

          If  this flag is specified, the environment is almost entirely cleared before the interactive shell is started, so you get an environment that more closely corresponds to the “real” Nix build. A few variables, in particular HOME, USER and DISPLAY, are retained.  Note that the shell
          used to run commands is obtained from NIX_BUILD_SHELL ⟨#env-NIX_BUILD_SHELL⟩ / <nixpkgs> from NIX_PATH, and therefore not affected by --pure.
```
Like by default it's impure (in a sense that it retains a few variables) until specified `--pure`.

I should have been more clearer in my comment above, but I hope I have made it clearer with this comment.
