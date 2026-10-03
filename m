From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc/doc-support: Add official styleguide rendered for documentation
Date: Sat, 03 Oct 2026 14:46:52 +0000
Message-ID: <567515.rc4173593216@nixpkgs.nixlore.dev>
In-Reply-To: <567515.rc4173195895@nixpkgs.nixlore.dev>
References: <567515@nixpkgs.nixlore.dev> <567515.rc4173195895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567515#discussion_r4173593216
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/doc-support/package.nix b/doc/doc-support/package.nix
> @@ -106,6 +107,7 @@ stdenvNoCC.mkDerivation (
>          ${documentation-highlighter}/loader.js
>  
>        cp -t out ./style.css ./anchor.min.js ./anchor-use.js
> +      ${pandoc}/bin/pandoc --include-in-header=${./style-guide-style.html} --include-before-body=${./header-styleguide.html} ${../styleguide.md}  > out/styleguide.html

One argument I could see for using pandoc to render in-tree "readme"-style documents (originally intended to be rendered as GitHub Flavoured Markdown) is that pandoc natively supports GFM, and even supports transcoding to other markdown formats.

If we use that argument, I'd expect to see:
- A pandoc lua filter to fixup relative links ([prior art](https://github.com/nix-community/nixvim/tree/1cdfef1a6eb583d65b606b04fc97687491479d62/docs/fix-links))
- Explicit  `-f --from` and `-t --to` flags (see [pandoc manual](https://pandoc.org/MANUAL.html#option--from)).


E.g., `--from gfm --to commonmark_x`, or better yet, explicitly list the supported "to" extensions.

> Extensions can be individually enabled or disabled by appending `+EXTENSION` or `-EXTENSION` to the format name. See [Extensions](https://pandoc.org/MANUAL.html#extensions)
