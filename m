From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] texlive.withPackages: use new buildEnv (finalAttrs: ...), init texliveFullWithDocs
Date: Sun, 03 May 2026 12:19:57 +0000
Message-ID: <506700.rc3178099355@nixpkgs.nixlore.dev>
In-Reply-To: <506700.rc3071021655@nixpkgs.nixlore.dev>
References: <506700@nixpkgs.nixlore.dev> <506700.rc3071021655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506700#discussion_r3178099355
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -1785,6 +1795,7 @@ with pkgs;
>      texliveSmall
>      texliveTeTeX
>      ;
> +  texliveFullWithDocs = texliveFull.overrideAttrs { withDocs = true; };

> Took me a second to remember where I heard about this... here and following comments about adding an environment 'with docs'

Actually, the blacklisting happens in `build-texlive-package.nix`, a change that was made 2 years ago. I completely forgot about it.
https://github.com/NixOS/nixpkgs/blob/89cf1fe7626cbc7f838bf6af68ef8cf60b00274c/pkgs/tools/typesetting/tex/texlive/build-texlive-package.nix#L75-78
Commit:
https://github.com/NixOS/nixpkgs/commit/bf054e513b95f045d15c5fc82aa2fc59811c22a3

We agreed at the time that `texliveFullWithDocs` was a better solution to the caching issue.
