From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] fetchgit: take `postCheckout` to allow gathering revision and commit metadata without leaving `.git`
Date: Tue, 16 Dec 2025 14:28:59 +0000
Message-ID: <465497.rc2623521088@nixpkgs.nixlore.dev>
In-Reply-To: <465497.patch.7e085677f996@nixpkgs.nixlore.dev>
References: <465497@nixpkgs.nixlore.dev> <465497.patch.7e085677f996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465497#discussion_r2623521088
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchgit/nix-prefetch-git b/pkgs/build-support/fetchgit/nix-prefetch-git
> @@ -181,9 +181,26 @@ checkout_hash(){
> [...]
> +        # Git remotes using the "dumb" protocol does not support shallow fetch;
> +        # fall back to deep fetch if shallow fetch failed.
> +        # TODO(@ShamrockLee): Determine whether the transfer protocol is smart reliably.
> +        if [[ -z "$deepClone" ]] || [[ -z "$fetchTags" ]]; then
> +            echo "This might be due to the dumb transfer protocol not supporting shallow fetch or no-tag cloning. Trying with \`--deep-clone' and \`--fetch-tags'..." >&2
> +            clean_git fetch --tags ${builder:+--progress} origin || return 1
> +        fi
> +    } || return 1

I think the nested `{ ... }` blocks here make this more difficult to read than it could be for no particular advantage. At least in my mind, the following would be clearer:

```bash
if [[ -n "$deepClone" ]]; then
    fetchTargetArgs=(origin)
else
    fetchTargetArgs=(--depth=1 origin "$hash")
fi

if ! clean_git fetch "${fetchTagsFlags[@]}" ${builder:+--progress} "${fetchTargetArgs[@]}"; then
    echo "ERROR: \`git fetch' failed." >&2
    # Git remotes using the "dumb protocol do not support shallow fetch; fall back to deep fetch if shallow fetch failed.
    # TODO(@ShamrockLee): Determine whether the transfer protocol is smart reliably.
    if [[ -z "$deepClone" || -z "$fetchTags" ]]; then
        echo "This might be due to the dumb transfer protocol not supporting shallow fetch or no-tag cloning..." >&2
        clean_git fetch --tags ${builder:+--progress} origin || return 1
    else
        return 1
    fi
fi
```
