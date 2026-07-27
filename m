From: "Vonfry" <Vonfry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacsPackages.ghostel: 0.44.0 -> 0.45.0
Date: Mon, 27 Jul 2026 14:57:02 +0000
Message-ID: <545669.rc3658333334@nixpkgs.nixlore.dev>
In-Reply-To: <545669.rc3650759967@nixpkgs.nixlore.dev>
References: <545669@nixpkgs.nixlore.dev> <545669.rc3650759967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545669#discussion_r3658333334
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

> we should patch ghostel to reuse the already packaged libghostty or ghostty if possible

I think we cannot to reuse the packed ghostty with following reasons:
1. `libghostty-vt` in nixpkgs is a c-exported lib instead of a zig-exported lib. And it is a dynamic lib instead of static one.
2. Similar to other fully static linking languages, such as rust and go, languages' own dependencies aren't able to reuse for others (or hard to do so). All packages have to  build their own dependencies, which are really different from the C-family ecosystem that provides both dynamic and static link libs for others.
