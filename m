From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bash: replace `util-linux` with `util-linuxMinimal`
Date: Mon, 10 Nov 2025 09:09:19 +0000
Message-ID: <441781.rc2509435457@nixpkgs.nixlore.dev>
In-Reply-To: <441781.rc2508355776@nixpkgs.nixlore.dev>
References: <441781@nixpkgs.nixlore.dev> <441781.rc2508355776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441781#discussion_r2509435457
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/bash/5.nix b/pkgs/shells/bash/5.nix
> @@ -49,7 +49,7 @@ lib.warnIf (withDocs != null)
>      # bionic libc is super weird and has issues with fortify outside of its own libc, check this comment:
>      # https://github.com/NixOS/nixpkgs/pull/192630#discussion_r978985593
>      # or you can check libc/include/sys/cdefs.h in bionic source code
> -    ++ lib.optional (stdenv.hostPlatform.libc == "bionic") "fortify";
> +    ++ lib.optionals (stdenv.hostPlatform.libc == "bionic") [ "fortify" ];

I made this change for several reasons, based on my experience reviewing thousands of PRs:

1. It reduces the cognitive load for contributors who aren’t familiar with the difference between `lib.optional` and `lib.optionals`
2. Using `lib.optionals` makes the use of a list "explicit", `lib.optional` makes it implicit
3. It prevents common mistakes where lists are unintentionally nested, e.g. `lib.optional <predicate> [ foo ]`
4. Opinionated: I prefer using `lib.optionals` when I deal with attributes requiring a list
