From: "caffineehacker" <caffineehacker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixVersions.nix_2_31: init at 2.31.0
Date: Wed, 03 Sep 2025 17:04:19 +0000
Message-ID: <437584.rc2319620741@nixpkgs.nixlore.dev>
In-Reply-To: <437584.rc2319480377@nixpkgs.nixlore.dev>
References: <437584@nixpkgs.nixlore.dev> <437584.rc2319480377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437584#discussion_r2319620741
X-GitHub-Login: caffineehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/nix/dependencies.nix b/pkgs/tools/package-management/nix/dependencies.nix
> @@ -8,7 +8,20 @@ regular@{
> [...]
> +        (attrs: {
> +          # Increase the initial mark stack size to avoid stack
> +          # overflows, since these inhibit parallel marking (see
> +          # GC_mark_some()). To check whether the mark stack is too
> +          # small, run Nix with GC_PRINT_STATS=1 and look for messages
> +          # such as `Mark stack overflow`, `No room to copy back mark
> +          # stack`, and `Grew mark stack to ... frames`.
> +          NIX_CFLAGS_COMPILE = "-DINITIAL_MARK_STACK_SIZE=1048576";

Nvm, it was such a quick fix I just made the PR now: https://github.com/NixOS/nixpkgs/pull/439910
