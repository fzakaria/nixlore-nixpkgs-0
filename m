From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencode: 1.0.78 -> 1.0.104
Date: Sat, 22 Nov 2025 10:27:11 +0000
Message-ID: <460710.rc2552901850@nixpkgs.nixlore.dev>
In-Reply-To: <460710.patch.27d49dfeb41c@nixpkgs.nixlore.dev>
References: <460710@nixpkgs.nixlore.dev> <460710.patch.27d49dfeb41c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460710#discussion_r2552901850
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/opencode/package.nix b/pkgs/by-name/op/opencode/package.nix
> @@ -125,19 +144,53 @@ stdenvNoCC.mkDerivation (finalAttrs: {
> [...]
> +    for pkg in ../../node_modules/.bun/@opentui+core-*; do
> +      if [ -d "$pkg" ]; then
> +        cp -r "$pkg" $out/lib/opencode/node_modules/.bun/$(basename "$pkg")
> +      fi
> +    done
> +
> +    mkdir -p $out/bin
> +    makeWrapper ${bun}/bin/bun $out/bin/opencode \

```suggestion
    makeWrapper ${lib.getExe bun} $out/bin/opencode \
```
