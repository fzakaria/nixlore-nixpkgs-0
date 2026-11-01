From: "Shrub24" <Shrub24@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mo-viewer: 1.6.9 -> 1.8.0
Date: Sun, 01 Nov 2026 07:52:28 +0000
Message-ID: <581409.c6555181172@nixpkgs.nixlore.dev>
In-Reply-To: <581409@nixpkgs.nixlore.dev>
References: <581409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581409#issuecomment-6555181172
X-GitHub-Login: Shrub24
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> As the [nixpkgs-review results](https://github.com/NixOS/nixpkgs/pull/581409#issuecomment-6553544772) show, this fails on aarch64-linux and aarch64-darwin. `devEngines.runtime` makes pnpm add Node.js as a dependency in the lockfile, with a prebuilt binary for each platform, but pnpm fetches only for host (build) platform. So the content of `pnpmDeps` and its hash differs per platform.
> 
> Instead, how about removing the Node.js runtime from `package.json` and `pnpm-lock.yaml`, like this:
> 
> ```nix
> frontend = stdenvNoCC.mkDerivation (finalFrontendAttrs: {
>   ...
>   src = applyPatches {
>     inherit (finalAttrs) src;
>     nativeBuildInputs = [ jq yq ];
>     postPatch = ''
>       pushd internal/frontend
>       jq 'del(.devEngines.runtime)' package.json > package.json.tmp
>       mv package.json.tmp package.json
>       yq -yi '
>         del(.importers["."].devDependencies.node)
>         | del(.packages | .[keys[] | select(startswith("node@runtime:"))])
>         | del(.snapshots | .[keys[] | select(startswith("node@runtime:"))])
>       ' pnpm-lock.yaml
>       popd
>     '';
>   };
>   ...
> });
> ```
> 
> With this, the `preBuild` symlink is no longer needed.

Agreed - I've pushed those changes as described :)
