From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] iortcw: 1.51c -> 1.51d
Date: Mon, 07 Sep 2026 12:37:16 +0000
Message-ID: <518405.rc3949788617@nixpkgs.nixlore.dev>
In-Reply-To: <518405.patch.9f423a6bda4b@nixpkgs.nixlore.dev>
References: <518405@nixpkgs.nixlore.dev> <518405.patch.9f423a6bda4b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518405#discussion_r3949788617
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/io/iortcw_sp/package.nix b/pkgs/by-name/io/iortcw_sp/package.nix
> @@ -67,17 +79,44 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +      mkdir -p "$out/bin"
> +
> +      for name in ${lib.escapeShellArgs bins}; do
> +        nameWithExt="$name.${arch}"
> +
> +        [ -x "$nameWithExt" ] || continue
> +
> +        makeWrapper "$out/opt/iortcw/$nameWithExt" "$out/bin/$name" \

```suggestion
        makeWrapper "$out/opt/iortcw/$name.${arch}" "$out/bin/$name" \
```
