From: "m1-s" <m1-s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/test-driver: only require kvm system features when forceAccel is set
Date: Mon, 01 Jun 2026 06:56:31 +0000
Message-ID: <524345.rc3332177207@nixpkgs.nixlore.dev>
In-Reply-To: <524345.rc3303466753@nixpkgs.nixlore.dev>
References: <524345@nixpkgs.nixlore.dev> <524345.rc3303466753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524345#discussion_r3332177207
X-GitHub-Login: m1-s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/testing/run.nix b/nixos/lib/testing/run.nix
> @@ -58,14 +58,14 @@ let
>        };
>        kvm = mkOption {
>          type = types.bool;
> -        default = isLinux;
> -        defaultText = lib.literalMD "`true` if built to run on Linux.";
> +        default = config.qemu.forceAccel && isLinux;

Yes but this is more than just a change of wording. 

Instead of silently falling back to tcg as we did before, we would now require the user to explicitly set an option for that. I did not want to go this route before because it breaks backwards compatibility and is more intrusive. The comments in this thread suggest that "nobody should be using tcg anyway". By making this breaking change, we potentially improve the situation for users that misconfigured their acceleration backend and are currently running slow tests without being aware of it.

If the maintainers confirm that they want to go this route, I support it and will change this PR accordingly.
