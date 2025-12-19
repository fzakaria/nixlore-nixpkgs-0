From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qqmusic: init darwin at 10.9.6.2
Date: Fri, 19 Dec 2025 11:15:11 +0000
Message-ID: <454489.rc2634761745@nixpkgs.nixlore.dev>
In-Reply-To: <454489.rc2633015737@nixpkgs.nixlore.dev>
References: <454489@nixpkgs.nixlore.dev> <454489.rc2633015737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454489#discussion_r2634761745
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/qq/qqmusic/package.nix b/pkgs/by-name/qq/qqmusic/package.nix
> @@ -29,113 +34,71 @@
> [...]
> +
> +      fetchurl
> +      stdenvNoCC
> +      undmg
> +      ;
> +  }
> +else
> +  import ./linux.nix {

I tried `nix build -L -f . --arg localSystem '(import ./lib).systems.examples.aarch64-multiplatform' --arg crossSystem '(import ./lib).systems.examples.gnu64' qqmusic` and it seems to at least eval.

Also with import you are still using `callPackage` from the same `pkgs` instance so I don't see any problem here.
