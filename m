From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pkgs/nixos-render-docs: replace inline tocs with collapsible sidebar
Date: Fri, 03 Jul 2026 10:57:49 +0000
Message-ID: <537810.c4875443602@nixpkgs.nixlore.dev>
In-Reply-To: <537810@nixpkgs.nixlore.dev>
References: <537810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537810#issuecomment-4875443602
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> cc @MattSturgeon not sure how nixvim uses nrd. need to check.
> Do you rely on any of these?

Don't think so, this should be fine.

Nixvim uses the manpage and commonmark renderers. Several other projects (like flake-parts website) also use the commonmark renderer.

I don't think the html-manual render will affect us, and hopefully not many other out-of-tree users.

I believe Home Manager _was_ using the HTML renderer, but as of https://github.com/nix-community/home-manager/pull/9515 they've moved to [their own renderer](https://github.com/nix-community/home-manager/blob/a4d410db95a6416d1008049330bd86b85b5db45a/docs/mdbook/render-options.py).[^1] EDIT: actually their custom harness is still using nixos-render-docs (commonmark) in its `render_namespace` function.

Stylix actually [renders](https://github.com/nix-community/stylix/blob/8bca95e381f44aea7f1bd98dd10ee0ca7b26e8c1/doc/default.nix#L424-L434) options to markdown at eval time! (Which doesn't benefit from in-store/rebuild caching or parallelism)

[^1]: cc @khaneliman - I don't love the duplicated effort, but maybe mdBook (and other markdown) users would benefit from maintaining a dedicated options->markdown rendering project, separate to nixos-render-docs?
