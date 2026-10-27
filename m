From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] python3Packages.mcp: 2.2.0 -> 2.3.0
Date: Tue, 27 Oct 2026 16:07:31 +0000
Message-ID: <578499.rc4391095479@nixpkgs.nixlore.dev>
In-Reply-To: <578499.rc4388630166@nixpkgs.nixlore.dev>
References: <578499@nixpkgs.nixlore.dev> <578499.rc4388630166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578499#discussion_r4391095479
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mc/mcp-server-filesystem/package.nix b/pkgs/by-name/mc/mcp-server-filesystem/package.nix
> @@ -8,17 +8,17 @@
> [...]
> -    hash = "sha256-tRx/ZCyHnDP3BmK/xOgVKtjlKCyKUfIll8y1sSDgzV8=";
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-gzT45m4S/S7sighNwYw4I01jiLsUrGh+9H9p0neaQDE=";
>    };
>  
>    postPatch = ''
> -    yq -i '.compilerOptions.types = ["node"]' tsconfig.json
> +    ${lib.getExe yq-go} -i '.compilerOptions.types = ["node"]' tsconfig.json

It's not found by `fetchNpmDeps`. You could use
```suggestion
    yq -i '.compilerOptions.types = ["node"]' tsconfig.json || true
```
or somehow pass yq-go to fetchNpmDeps' nativeBuildInputs.
If you do the former please add a comment explaining `|| true`.
