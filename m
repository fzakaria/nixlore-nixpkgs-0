From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos-render-docs: extend admonition support
Date: Sun, 05 Jul 2026 03:37:19 +0000
Message-ID: <538502.rc3524245727@nixpkgs.nixlore.dev>
In-Reply-To: <538502.patch.e8e381c99866@nixpkgs.nixlore.dev>
References: <538502@nixpkgs.nixlore.dev> <538502.patch.e8e381c99866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538502#discussion_r3524245727
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nixos-render-docs/src/nixos_render_docs/md.py b/pkgs/by-name/ni/nixos-render-docs/src/nixos_render_docs/md.py
> @@ -579,6 +579,53 @@ def do_add(md: markdown_it.MarkdownIt) -> None:
>  
>      return do_add
>  
> +
> +def _gfm_alerts(md: markdown_it.MarkdownIt) -> None:
> +
> +    _ALERT_PATTERN = re.compile(r"^\[\!(TIP|NOTE|IMPORTANT|WARNING|CAUTION)\]\s*", re.IGNORECASE)

This also matches `> [!NOTE] same line` because the pattern does not require a line break after the marker. GitHub renders that as a normal blockquote, while this rewrites it as an admonition and drops the marker text. Please require end-of-line after the marker.

```suggestion
    _ALERT_PATTERN = re.compile(r"^\[\!(TIP|NOTE|IMPORTANT|WARNING|CAUTION)\][ \t]*(?:\n|$)", re.IGNORECASE)
```
