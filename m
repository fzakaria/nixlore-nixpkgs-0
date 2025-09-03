From: "caffineehacker" <caffineehacker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixVersions.nix_2_31: init at 2.31.0
Date: Wed, 03 Sep 2025 16:19:32 +0000
Message-ID: <437584.rc2319480377@nixpkgs.nixlore.dev>
In-Reply-To: <437584.patch.f6cbf3ec4025@nixpkgs.nixlore.dev>
References: <437584@nixpkgs.nixlore.dev> <437584.patch.f6cbf3ec4025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437584#discussion_r2319480377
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

It looks like this is breaking anyone who sets env.NIX_CFLAGS_COMPILE globally. Previously there were efforts to ensure we only use env.NIX_CFLAGS_COMPILE and not the attrs.NIX_CFLAGS_COMPILE (see https://github.com/NixOS/nixpkgs/pull/217206).

Is there any reason this needs to be directly in attrs or was this just a small oversight and we can move to using env?
