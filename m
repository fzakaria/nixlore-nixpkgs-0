From: "myaaaaaaaaa" <myaaaaaaaaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gemini-cli: build bundle, 0.30.0 -> 0.31.0
Date: Mon, 09 Mar 2026 18:16:04 +0000
Message-ID: <493475.rc2907146287@nixpkgs.nixlore.dev>
In-Reply-To: <493475.patch.d5725f96cf8f@nixpkgs.nixlore.dev>
References: <493475@nixpkgs.nixlore.dev> <493475.patch.d5725f96cf8f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493475#discussion_r2907146287
X-GitHub-Login: myaaaaaaaaa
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

Would you be up for packaging node-pty and keytar into nixpkgs instead? That way, we can avoid this hack, [and `gemini-cli-bin` would be able to benefit as well.](https://github.com/NixOS/nixpkgs/issues/494135)
