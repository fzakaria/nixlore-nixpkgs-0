From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] polymc: init at 8.2-unstable-2026-10-29
Date: Sat, 30 May 2026 15:50:29 +0000
Message-ID: <461881.rc3328961031@nixpkgs.nixlore.dev>
In-Reply-To: <461881.patch.b7d430b168d4@nixpkgs.nixlore.dev>
References: <461881@nixpkgs.nixlore.dev> <461881.patch.b7d430b168d4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461881#discussion_r3328961031
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/po/polymc-unwrapped/package.nix b/pkgs/by-name/po/polymc-unwrapped/package.nix
> @@ -0,0 +1,143 @@
> [...]
> +    problems = lib.optionalAttrs (!stdenv.hostPlatform.isLinux && gamemodeSupport) {
> +      broken.message = "${gamemode.pname} is only supported on Linux.";
> +    };
> +    platforms = [
> +      "x86_64-freebsd"
> +    ]
> +    ++ lib.platforms.linux
> +    ++ lib.platforms.darwin

Interestingly, CI [is seeing this as zero rebuilds](https://github.com/NixOS/nixpkgs/actions/runs/26685159990?pr=461881#summary-78652236860) on darwin...

~~(Just an observation, not review feedback)~~

cc @NixOS/nixpkgs-ci is this a bug on our end?

EDIT: not a CI bug, [see below](https://github.com/NixOS/nixpkgs/pull/461881#pullrequestreview-4395621436). But maybe CI could be clearer about eval failures?
