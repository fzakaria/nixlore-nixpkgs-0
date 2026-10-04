From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] {docs,pkgs}: add required ids for documentation nodes
Date: Sun, 04 Oct 2026 12:10:01 +0000
Message-ID: <570128.rc4177486942@nixpkgs.nixlore.dev>
In-Reply-To: <570128.patch.09e0ae43ef8f@nixpkgs.nixlore.dev>
References: <570128@nixpkgs.nixlore.dev> <570128.patch.09e0ae43ef8f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570128#discussion_r4177486942
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nixos-render-docs/src/nixos_render_docs/manual.py b/pkgs/by-name/ni/nixos-render-docs/src/nixos_render_docs/manual.py
> @@ -717,8 +719,16 @@ def _load_config(self) -> ConfigManifest | None:
> [...]
> +        nodes = [self._parse_config_node(item, f"{where}[{idx}]", src)
>                  for idx, item in enumerate(items)]
> +        seen = set()
> +        for item in items:
> +            nid = item.get("id")
> +            if nid:
> +                if nid in seen:
> +                    raise SrcError(src=src, description=f"{where}: id must be unique, got {nid}")

I would recommend

- backtick-formatting `id` to show that it's a keyword and
- quoting and explicitly saying that `nid` is duplicated here, to avoid ambiguous error messages like "id must be unique, got index".

Maybe something like this:

```suggestion
                    raise SrcError(src=src, description=f"{where}: `id` must be unique within `children`, got duplicate {nid!r}")
```

Also, would it be possible to collect all such errors before raising, to simplify fixing all the errors before retrying?
