From: "tebriel" <tebriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] navidrome: Do not rebuild Navidrome when using plugins, to plugin selector
Date: Tue, 13 Oct 2026 20:34:21 +0000
Message-ID: <570661.rc4263724214@nixpkgs.nixlore.dev>
In-Reply-To: <570661.patch.1e3a4fdb3585@nixpkgs.nixlore.dev>
References: <570661@nixpkgs.nixlore.dev> <570661.patch.1e3a4fdb3585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570661#discussion_r4263724214
X-GitHub-Login: tebriel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/na/navidrome-unwrapped/package.nix b/pkgs/by-name/na/navidrome-unwrapped/package.nix
> @@ -0,0 +1,119 @@
> [...]
> +
> +  excludedPackages = [
> +    "plugins"
> +  ];
> +
> +  ldflags = [
> +    "-X"
> +    "github.com/navidrome/navidrome/consts.gitSha=${finalAttrs.src.rev}"

this already was a problem before the unwrapped but just wanted to note if you had thoughts: this isn't a `gitSha` it's a tag. I think other packages just leave it as undefined. Fine to leave as is just wanted to note.
