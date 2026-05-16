From: "iamanaws" <iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] husky: 8.0.3 -> 9.1.7
Date: Sat, 16 May 2026 13:58:07 +0000
Message-ID: <494397.rc3252897133@nixpkgs.nixlore.dev>
In-Reply-To: <494397.patch.99c1c4b80854@nixpkgs.nixlore.dev>
References: <494397@nixpkgs.nixlore.dev> <494397.patch.99c1c4b80854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494397#discussion_r3252897133
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hu/husky/package.nix b/pkgs/by-name/hu/husky/package.nix
> @@ -2,27 +2,52 @@
> [...]
> +    runHook preInstall
> +
> +    mkdir -p $out/lib/node_modules/husky
> +    cp {index,bin}.js $out/lib/node_modules/husky
> +    cp husky $out/lib/node_modules/husky
> +
> +    mkdir -p $out/bin
> +    ln -s $out/lib/node_modules/husky/bin.js $out/bin/husky

actually would be even nicer using install, but it's a preference choice

```suggestion
    mkdir -p $out/bin
    install -Dm755 bin.js husky -t $out/lib/node_modules/husky
    install -Dm644 index.js -t $out/lib/node_modules/husky
    ln -s ../lib/node_modules/husky/bin.js $out/bin/husky
```
