From: "matshch" <matshch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gemini-cli: build bundle, 0.30.0 -> 0.31.0
Date: Thu, 26 Feb 2026 14:28:18 +0000
Message-ID: <493475.rc2859352357@nixpkgs.nixlore.dev>
In-Reply-To: <493475.rc2857013839@nixpkgs.nixlore.dev>
References: <493475@nixpkgs.nixlore.dev> <493475.rc2857013839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493475#discussion_r2859352357
X-GitHub-Login: matshch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ge/gemini-cli/package.nix b/pkgs/by-name/ge/gemini-cli/package.nix
> @@ -73,38 +73,30 @@ buildNpmPackage (finalAttrs: {
> [...]
> -    mkdir -p $out/{bin,share/gemini-cli}
>  
> +    mkdir -p $out/{bin,share}
> +    cp -r bundle $out/share/gemini-cli
> +
> +    # We only want to keep optionalDependencies (like @lydell/node-pty) to keep the closure size small,
> +    # as regular dependencies are already bundled via esbuild into gemini.js.
> +    jq '.dependencies = {} | del(.devDependencies) | del(.workspaces)' package.json > package.json.tmp && mv package.json.tmp package.json

I'm not sure how to better fit it in their infrastructure, so I've created an issue instead: https://github.com/google-gemini/gemini-cli/issues/20445
