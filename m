From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: don't use sha256 and non-sri hashes in user docs
Date: Fri, 05 Jun 2026 14:31:04 +0000
Message-ID: <522716.rc3363328321@nixpkgs.nixlore.dev>
In-Reply-To: <522716.rc3361552671@nixpkgs.nixlore.dev>
References: <522716@nixpkgs.nixlore.dev> <522716.rc3361552671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522716#discussion_r3363328321
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2605.section.md b/nixos/doc/manual/release-notes/rl-2605.section.md
> @@ -23,11 +23,11 @@
> [...]
> -    # latest commit of the stable channel and `nix-prefetch-url --unpack`
> -    # to compute its sha256 hash.
> +    # latest commit of the stable channel and `nix --extra-experimental-features nix-command store prefetch-file --unpack`
> +    # to compute its hash.
>      nixpkgs = builtins.fetchTarball {
>        url = "https://github.com/NixOS/nixpkgs/archive/c217913993d6.tar.gz";
> -      sha256 = "026mprs324330pfazlgbw987qmsa8ligglarvqbcxzig2kgw0lqg";
> +      hash = "sha256-D1PA3xQv/s4W3lnR9yJFSld8UOLr0a/cBWMQMXS+1Qg=";

Well, that's my assumption too, which is why I assumed users who are migrating are using `nixos-rebuild`, which evaluates with a newer Nix. If that's not working, we can revert this and backport.
