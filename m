From: "Mynacol" <Mynacol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] deno: build librusty_v8 from source
Date: Thu, 26 Feb 2026 22:17:38 +0000
Message-ID: <489526.rc2861554602@nixpkgs.nixlore.dev>
In-Reply-To: <489526.rc2861347737@nixpkgs.nixlore.dev>
References: <489526@nixpkgs.nixlore.dev> <489526.rc2861347737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489526#discussion_r2861554602
X-GitHub-Login: Mynacol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/de/deno/librusty_v8.nix b/pkgs/by-name/de/deno/librusty_v8.nix
> @@ -1,12 +1,145 @@
> [...]
> +  };
> +
> +  checkFlags = [
> +    "--skip=scope::tests::deref_types"
> +    "--skip=tests::clear_all_context_slots"
> +    "--skip=ui"
> +    "--skip=scope"
> +  ];

The two first skips can be included, they might have stem from different past compiler flags.
The bottom two skips are quite probably rustc version caused. I added a comment with the version numbers.
