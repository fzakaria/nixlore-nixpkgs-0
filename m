From: "wrvsrx" <wrvsrx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.sphinxcontrib-newsfeed: make it work with sphinx 9.1
Date: Wed, 25 Feb 2026 05:33:19 +0000
Message-ID: <493590.rc2850952947@nixpkgs.nixlore.dev>
In-Reply-To: <493590.rc2850023003@nixpkgs.nixlore.dev>
References: <493590@nixpkgs.nixlore.dev> <493590.rc2850023003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493590#discussion_r2850952947
X-GitHub-Login: wrvsrx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sphinxcontrib-newsfeed/fix-for-sphinx-9.1.patch b/pkgs/development/python-modules/sphinxcontrib-newsfeed/fix-for-sphinx-9.1.patch
> @@ -0,0 +1,16 @@
> [...]
> +                 replacement.append(section_node)
> +                 env.resolve_references(rss_item_description, docname, app.builder)
> +                 if app.builder.format == 'html':
> +-                    rss_item_description = app.builder.render_partial(
> +-                                                    rss_item_description)['body']
> ++                    rendered = app.builder.render_partial(rss_item_description)
> ++                    # Sphinx 9.1+ changed 'body' to 'fragment'
> ++                    rss_item_description = rendered.get('fragment', rendered.get('body', ''))

I got this patch from https://github.com/prometheusresearch/sphinxcontrib-newsfeed/pull/7, and I prefer to keep it consistent with the PR.
