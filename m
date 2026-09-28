From: "HugoMartel" <HugoMartel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rocqide & rocqide-server packages
Date: Mon, 28 Sep 2026 08:11:44 +0000
Message-ID: <544993.rc4119911551@nixpkgs.nixlore.dev>
In-Reply-To: <544993.rc4119573127@nixpkgs.nixlore.dev>
References: <544993@nixpkgs.nixlore.dev> <544993.rc4119573127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544993#discussion_r4119911551
X-GitHub-Login: HugoMartel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/rocq-modules/rocqide-server/default.nix b/pkgs/development/rocq-modules/rocqide-server/default.nix
> @@ -0,0 +1,113 @@
> [...]
> +      || rocq-core.version == "dev"
> +    then
> +      {
> +        # Don't use a hash since we can't pin a particular commit if we choose
> +        # to build the upstream `master` branch of Rocq.
> +        version = "dev"; # Same behavior as in rocq-core
> +        src = (rocq-core.override { version = "master"; }).src;
> +      }

For the `rocq-core.override` bits, I didn't find an alternative way of reusing the `src` parameters of `rocq-core` (both in the `master`/`dev` condition, and in the other releases). I just may not know enough nix to think about a clean way of doing so.

The alternative I envisioned was to redefine all release hashes and use a `lib.switch` like many other `nixpkgs` Rocq packages derivations. Maybe it's preferable here then? (if the alternative is a cumbersome and partially wrong as you mentioned)
