From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mcp-server-{filesystem,memory,sequential-thinking}: migrate to typescript 7
Date: Sun, 06 Sep 2026 17:53:49 +0000
Message-ID: <560526.rc3944775294@nixpkgs.nixlore.dev>
In-Reply-To: <560526.patch.42af1bcd3c17@nixpkgs.nixlore.dev>
References: <560526@nixpkgs.nixlore.dev> <560526.patch.42af1bcd3c17@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560526#discussion_r3944775294
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mc/mcp-server-filesystem/package.nix b/pkgs/by-name/mc/mcp-server-filesystem/package.nix
> @@ -16,8 +17,14 @@ buildNpmPackage (finalAttrs: {
>      hash = "sha256-tRx/ZCyHnDP3BmK/xOgVKtjlKCyKUfIll8y1sSDgzV8=";
>    };
>  
> +  postPatch = ''
> +    jq '.compilerOptions.types = [ "node" ]' tsconfig.json > tsconfig.json.new
> +    mv tsconfig.json.new tsconfig.json

```suggestion
    yq -i '.compilerOptions.types = ["node"]' tsconfig.json
```

(to be tested, but pretty sure this works)
