From: "Vonfry" <Vonfry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacsPackages.ghostel: 0.44.0 -> 0.45.0
Date: Sun, 26 Jul 2026 02:53:47 +0000
Message-ID: <545669.rc3651606334@nixpkgs.nixlore.dev>
In-Reply-To: <545669.rc3650759967@nixpkgs.nixlore.dev>
References: <545669@nixpkgs.nixlore.dev> <545669.rc3650759967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545669#discussion_r3651606334
X-GitHub-Login: Vonfry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/ghostel/package.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/ghostel/package.nix
> @@ -54,13 +54,13 @@ in
>  melpaBuild (finalAttrs: {
>    pname = "ghostel";
>  
> -  version = "0.44.0";
> +  version = "0.45.0";

> They need exact 0.15.2 version of zig. This can cause issue if our zig_0_15 changes in the future.

In fact, the need is mainly caused by [ghostty](https://github.com/ghostty-org/ghostty/issues/12228) instead of ghostel itself. And ghostty is migrating into 0.16. As my expect, the 0.15.3 won't have too much break changes, the current zig_0_15 will be fine in a short future.
For zig 0.16, we have to wait ghostty to support it fully. ghostel's zig module is just a bridge between ghostty and emacs. The compatibility is mainly on the pinned ghostty instead of zig version for ghostel.
