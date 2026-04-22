From: "delafthi" <delafthi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencode: 1.14.19 -> 1.14.20
Date: Wed, 22 Apr 2026 19:07:27 +0000
Message-ID: <512466.rc3126319431@nixpkgs.nixlore.dev>
In-Reply-To: <512466.patch.ff4a2e549736@nixpkgs.nixlore.dev>
References: <512466@nixpkgs.nixlore.dev> <512466.patch.ff4a2e549736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512466#discussion_r3126319431
X-GitHub-Login: delafthi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/opencode/package.nix b/pkgs/by-name/op/opencode/package.nix
> @@ -94,6 +94,15 @@ stdenvNoCC.mkDerivation (finalAttrs: {
> [...]
> +    # prettier is a root workspace devDependency dynamically imported by the
> +    # `opencode generate` dev command (src/cli/cmd/generate.ts).  Bun's
> +    # single-file compiler cannot resolve dynamic imports that live outside
> +    # the package's own node_modules.  Marking them external lets the binary
> +    # compile; the generate sub-command is not shipped to end-users.
> +    substituteInPlace packages/opencode/script/build.ts \
> +      --replace-fail 'external: ["node-gyp"]' \
> +        'external: ["node-gyp", "prettier", "prettier/plugins/babel", "prettier/plugins/estree"]'

This isn't necessary. The [diff between 1.14.19 and 1.14.20](https://github.com/anomalyco/opencode/compare/v1.14.19...v1.14.20) shows no changes in `packages/opencode/script/build.ts`. Build succeeds just fine without it - tested on `aarch64-darwin`.


```suggestion
```

Update commit message accordingly.
