From: "coolcuber" <coolcuber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] macaulay2: various cleanups
Date: Tue, 29 Sep 2026 01:40:00 +0000
Message-ID: <568020.rc4128758539@nixpkgs.nixlore.dev>
In-Reply-To: <568020.rc4128581006@nixpkgs.nixlore.dev>
References: <568020@nixpkgs.nixlore.dev> <568020.rc4128581006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568020#discussion_r4128758539
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/macaulay2/default.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/macaulay2/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +  macaulay2,
> +}:
> +melpaBuild (finalAttrs: {
> +  pname = "macaulay2";
> +  ename = "M2";
> +
> +  # the version can't contain numbers that start with 0 (e.g. 06)
> +  version = "1.26.6";

Yeah, I would love to be able to do something else, but the builder breaks the version up into something like "1 26 6" (in this case) and then says the tarball doesn't have the right name.  Fortunately, I do almost all of the modifying Macaulay2, so I was just going to do it by hand whenever there's an update (these only happen twice a year).  Is it better to use the unstable versioning scheme, even when there are versioned releases (they're just not tagged)?
