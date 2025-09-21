From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] lib.makeAlias: init with by-name support
Date: Sun, 21 Sep 2025 15:14:29 +0000
Message-ID: <442066.rc2366271935@nixpkgs.nixlore.dev>
In-Reply-To: <442066.patch.8fad5a400674@nixpkgs.nixlore.dev>
References: <442066@nixpkgs.nixlore.dev> <442066.patch.8fad5a400674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442066#discussion_r2366271935
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/customisation.nix b/lib/customisation.nix
> @@ -365,6 +378,35 @@ rec {
> [...]
> +      release ? null,
> +    }:
> +    assert type == "alias";
> +    if release == null then
> +      self.${package}
> +    else if release != currentRelease then
> +      if package == null then
> +        abort "Throw for '${name}' was added in ${release}. The alias must now be removed."

A warning seems like it may be better? Then you can scoop them all up at once, and perhaps do something with `unsafeGetAttrPos` to list all the files that need changing.
