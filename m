From: "hpfr" <hpfr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] guix: 1.5.0 -> 1.5.0-unstable-2026-08-23
Date: Sun, 23 Aug 2026 20:17:36 +0000
Message-ID: <555822.rc3839495777@nixpkgs.nixlore.dev>
In-Reply-To: <555822.rc3839477903@nixpkgs.nixlore.dev>
References: <555822@nixpkgs.nixlore.dev> <555822.rc3839477903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555822#discussion_r3839495777
X-GitHub-Login: hpfr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gu/guix/package.nix b/pkgs/by-name/gu/guix/package.nix
> @@ -40,18 +40,15 @@
> [...]
> +  rev = "bf8a5bce1bdbddc2a0097e153ef06210d637e398";
>  
>    src = fetchgit {
>      url = "https://codeberg.org/guix/guix.git";
> -    tag = "v${finalAttrs.version}";
> -    hash = "sha256-/g8JMUGM5GaZjtPLnl4vlrBNYMxSTjsHUDdhKLtHaQA=";
> +    rev = finalAttrs.rev;
> +    hash = "sha256-Emd26l9buF1P7Dj14ulT6W6lrNC3PSTY4steU1I7T84=";

Does `rev` from `fetchgit` get automagically promoted to the top level attribute set somehow so `finalAttrs.rev` still works? When I grepped the repo for uses of `finalAttrs.rev`, `hopper` and `zf` seemed to set `rev` at the top level.
