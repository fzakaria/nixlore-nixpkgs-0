From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Reapply "nixos/nixpkgs.config: make use of the module defined in config
Date: Mon, 10 Aug 2026 14:07:07 +0000
Message-ID: <523622.rc3750229513@nixpkgs.nixlore.dev>
In-Reply-To: <523622.rc3744380149@nixpkgs.nixlore.dev>
References: <523622@nixpkgs.nixlore.dev> <523622.rc3744380149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523622#discussion_r3750229513
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/test/default.nix b/pkgs/test/default.nix
> @@ -128,6 +128,26 @@ in
> [...]
> +      ''
> +        export HOME=$TMPDIR
> +        nix-unit --eval-store "$HOME" ${./config-nix-unit.nix} \
> +          --arg nixpkgsPath "${
> +            builtins.path {
> +              path = pkgs.path;
> +              name = "source";
> +            }

Using `pkgs.path` would re-introduce the channel-blocking issue, why https://github.com/NixOS/nixpkgs/pull/489889 (original PR) was reverted. See comment: https://github.com/NixOS/nixpkgs/pull/489889#issuecomment-4397156333 

Maybe we could apply a sourceFilter so only changes in `pkgs/top-level` invalidate the nixpkgs-config tests.
