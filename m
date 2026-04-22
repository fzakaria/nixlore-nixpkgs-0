From: "chrisportela" <chrisportela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencode: 1.14.19 -> 1.14.20
Date: Wed, 22 Apr 2026 20:22:28 +0000
Message-ID: <512466.rc3126698108@nixpkgs.nixlore.dev>
In-Reply-To: <512466.rc3126319431@nixpkgs.nixlore.dev>
References: <512466@nixpkgs.nixlore.dev> <512466.rc3126319431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512466#discussion_r3126698108
X-GitHub-Login: chrisportela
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

Okay, I've confirmed that it does build for me without this change. 

I had originally got _the following_ which was the reason for the change.
```
(!) Some chunks are larger than 500 kB after minification. Consider:
- Using dynamic import() to code-split the application
- Use build.rollupOptions.output.manualChunks to improve chunking: https://rollupjs.org/configuration-options/#output-manualchunks
- Adjust chunk size limit for this warning via build.chunkSizeWarningLimit.
✓ built in 5.83s
building opencode-linux-x64
32 |     const prettier = await import("prettier")
                                       ^
error: Could not resolve: "prettier". Maybe you need to "bun install"?
    at /build/source/packages/opencode/src/cli/cmd/generate.ts:32:35

33 |     const babel = await import("prettier/plugins/babel")
                                    ^
error: Could not resolve: "prettier/plugins/babel". Maybe you need to "bun install"?
    at /build/source/packages/opencode/src/cli/cmd/generate.ts:33:32

34 |     const estree = await import("prettier/plugins/estree")
                                     ^
error: Could not resolve: "prettier/plugins/estree". Maybe you need to "bun install"?
    at /build/source/packages/opencode/src/cli/cmd/generate.ts:34:33

Bun v1.3.11 (Linux x64)
```

I was overriding the existing package in another repo. I am guessing my version of nixpkgs there is too old or a hash wasn't being updated in the right order and something was cached.
