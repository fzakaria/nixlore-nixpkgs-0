From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] chatgpt: support linux
Date: Sat, 03 Oct 2026 20:15:45 +0000
Message-ID: <551713.rc4174683938@nixpkgs.nixlore.dev>
In-Reply-To: <551713.patch.5bd179da8ae6@nixpkgs.nixlore.dev>
References: <551713@nixpkgs.nixlore.dev> <551713.patch.5bd179da8ae6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551713#discussion_r4174683938
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ch/chatgpt/package.nix b/pkgs/by-name/ch/chatgpt/package.nix
> @@ -1,49 +1,246 @@
> [...]
> +    # Keep only the native prebuild for this platform and architecture.
> +    resources="$out/lib/chatgpt/resources"
> +    find "$resources" -type d -name prebuilds -print0 | while IFS= read -r -d "" prebuildsPath; do
> +      find "$prebuildsPath" -mindepth 1 -maxdepth 1 \
> +        ! -name "*${platform}-${arch}" \
> +        -exec rm -rf -- {} +
> +    done
> +    find "$resources" -type f -name '*.musl.node' -delete

```suggestion
```
