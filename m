From: "lukaswrz" <lukaswrz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] beansprout: init at 1.1.1
Date: Mon, 26 Oct 2026 21:12:19 +0000
Message-ID: <574533.rc4382540293@nixpkgs.nixlore.dev>
In-Reply-To: <574533.rc4369459097@nixpkgs.nixlore.dev>
References: <574533@nixpkgs.nixlore.dev> <574533.rc4369459097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574533#discussion_r4382540293
X-GitHub-Login: lukaswrz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/be/beansprout/package.nix b/pkgs/by-name/be/beansprout/package.nix
> @@ -0,0 +1,91 @@
> [...]
> +  zig,
> +
> +  withManpages ? true,
> +}:
> +
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "beansprout";
> +  version = "1.2.0-unstable-2026-10-21";

Right. I originally specified 1.2.0 because the [`build.zig.zon`](https://codeberg.org/beansprout/beansprout/src/commit/a025ff1caeb3a79fae9e730c3d36dba1fb3a13ed/build.zig.zon#L7) said `1.2.0-dev`, but looking at [pkgs/README.md#versioning](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#versioning) again, it says:

> If a package is a commit from a repository without a version assigned, then the `version` attribute _should_ be the latest upstream version preceding that commit, followed by `-unstable-` and the date of the (fetched) commit.

Either way, I think just using 1.1.1 is best.
