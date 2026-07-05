From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos-render-docs: extend admonition support
Date: Sun, 05 Jul 2026 03:37:19 +0000
Message-ID: <538502.rc3524245728@nixpkgs.nixlore.dev>
In-Reply-To: <538502.patch.e8e381c99866@nixpkgs.nixlore.dev>
References: <538502@nixpkgs.nixlore.dev> <538502.patch.e8e381c99866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538502#discussion_r3524245728
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nixos-render-docs/src/nixos_render_docs/md.py b/pkgs/by-name/ni/nixos-render-docs/src/nixos_render_docs/md.py
> @@ -579,6 +579,53 @@ def do_add(md: markdown_it.MarkdownIt) -> None:
> [...]
> +        for token in state.tokens:
> +            match token.type:
> +                case "blockquote_open":
> +                    stack.append(Entry(token))
> +
> +                case "inline":
> +                    # Record the first inline token encountered within this blockquote
> +                    if stack and stack[-1].content is None:

This records the first inline token anywhere under the blockquote, not just the first paragraph child. GitHub keeps `> - [!NOTE]\n>   list text` as a quoted list and `> # [!NOTE]` as a quoted heading, but this rewrites both as admonitions (`**Note:**  - list text` / `**Note:** #`). Please only consider the first direct paragraph child of the blockquote.
