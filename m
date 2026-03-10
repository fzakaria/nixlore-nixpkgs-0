From: "matshch" <matshch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gemini-cli: build bundle, 0.30.0 -> 0.31.0
Date: Tue, 10 Mar 2026 00:28:21 +0000
Message-ID: <493475.rc2908632473@nixpkgs.nixlore.dev>
In-Reply-To: <493475.rc2907146287@nixpkgs.nixlore.dev>
References: <493475@nixpkgs.nixlore.dev> <493475.rc2907146287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493475#discussion_r2908632473
X-GitHub-Login: matshch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ge/gemini-cli/package.nix b/pkgs/by-name/ge/gemini-cli/package.nix
> @@ -70,42 +72,35 @@ buildNpmPackage (finalAttrs: {
> [...]
> -    mkdir -p $out/{bin,share/gemini-cli}
>  
> +    mkdir -p $out/{bin,share}
> +    cp -r bundle $out/share/gemini-cli
> +
> +    # We only want to keep optionalDependencies (like @lydell/node-pty) to keep the closure size small,
> +    # as regular dependencies are already bundled via esbuild into gemini.js.
> +    jq '.dependencies = {} | del(.devDependencies) | del(.workspaces)' package.json > package.json.tmp && mv package.json.tmp package.json

I'm not quite sure how to package node modules as separate packages. I can look into it, but probably that should be handled as separate PRs.
