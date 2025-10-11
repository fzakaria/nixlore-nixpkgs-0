From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages: migrate to by-name
Date: Sat, 11 Oct 2025 01:53:15 +0000
Message-ID: <449896.rc2422367926@nixpkgs.nixlore.dev>
In-Reply-To: <449896.patch.d872f492a19d@nixpkgs.nixlore.dev>
References: <449896@nixpkgs.nixlore.dev> <449896.patch.d872f492a19d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449896#discussion_r2422367926
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -6,7 +6,13 @@
> [...]
> -self: super: with self; {
> +self: super:
> +with self;
> +
> +# Import packages from by-name structure
> +(import ./by-name-overlay.nix ../development/python-modules/by-name self super)
> +
> +// {

As the person who introduced `pkgs/by-name` on the main package set, this really isn't enough, because `by-name-overlay.nix` is designed for optimal performance, but this also means that it doesn't do any checking whatsoever:

https://github.com/NixOS/nixpkgs/blob/c8a1939887ee6e5f5aae29ce97321c0d83165f7d/pkgs/top-level/by-name-overlay.nix#L1-L4

So if there's ever a PR that e.g. uses `default.nix` instead of `package.nix`, or creates `pkgs/by-name/h/hello`, there won't be a good error if any at all. There's [more that gets checked](https://github.com/NixOS/nixpkgs-vet?tab=readme-ov-file#validity-checks) though, such as:
- That each package directory is self-contained and isn't referring outside itself, making it very easy to move/migrate packages in the future.
- That each attribute is actually a derivation and not something else (I guess not as crucial for python though)
- That `pkgs.hello` is actually defined by `pkgs/by-name/he/hello` and not overridden by something else, so people aren't left wondering why their changes don't apply

All of these checks are designed with the goal of ensuring that `pkgs/by-name` is a fool-proof, well-behaved structure that can be relied upon and consumed by tooling.

Because of that, I'd really like this work to be more CI oriented by extending nixpkgs-vet to support other package sets like this. I already wrote a plan for how this can work, and I'd be happy to review PRs working towards it: https://github.com/NixOS/nixpkgs-vet/issues/31. If we can get this implemented, we'll have a really smooth path towards migrating all relevant package sets to a `pkgs/by-name` directory. And because of how nixpkgs-vet is written, you can fairly easily get a gradual "ratchet" migration to start enforcing `pkgs/by-name` before having to migrate everything, which fixes the rebase problem here.
