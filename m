From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] {docs,pkgs}: add required ids for documentation nodes
Date: Sun, 04 Oct 2026 12:14:39 +0000
Message-ID: <570128.rc4177509709@nixpkgs.nixlore.dev>
In-Reply-To: <570128.patch.09e0ae43ef8f@nixpkgs.nixlore.dev>
References: <570128@nixpkgs.nixlore.dev> <570128.patch.09e0ae43ef8f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570128#discussion_r4177509709
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nixos-render-docs/src/nixos_render_docs/manual.py b/pkgs/by-name/ni/nixos-render-docs/src/nixos_render_docs/manual.py
> @@ -748,19 +758,25 @@ def _parse_config_node(self, item: Any, where: str, src: str) -> ConfigNode:
> [...]
>                      description=f"{where}: a collection accepts neither 'label' nor 'id-prefix'")
>              return ConfigCollection(collection=item['collection'], type=typ)
> +
> +        nid = item.get('id')
> +        if not isinstance(nid, str) or not _ID_SEGMENT.fullmatch(nid):
> +            raise SrcError(
> +                src=src,
> +                description=f"{where}: 'id' must be lowercase letters, digits and dashes, got {nid!r}")

Could this include the regex? As written, users could create an id like "-foo", which is not treated as valid but looks like it according to this description. Maybe something like this:


```suggestion
                description=f"{where}: 'id' must be lowercase letters and digits optionally separated by dashes (regex {_ID_SEGMENT!r}), got {nid!r}")
```
