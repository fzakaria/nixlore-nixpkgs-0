From: "blackheaven" <blackheaven@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] codegraph: fix node segfault
Date: Tue, 20 Oct 2026 18:45:05 +0000
Message-ID: <576488.rc4328869452@nixpkgs.nixlore.dev>
In-Reply-To: <576488.patch.05b51d2e09dc@nixpkgs.nixlore.dev>
References: <576488@nixpkgs.nixlore.dev> <576488.patch.05b51d2e09dc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576488#discussion_r4328869452
X-GitHub-Login: blackheaven
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/codegraph/package.nix b/pkgs/by-name/co/codegraph/package.nix
> @@ -55,7 +49,7 @@ stdenv.mkDerivation (finalAttrs: {
>  
>      mkdir -p $out/lib/codegraph
>      cp -r lib $out/lib/codegraph/lib
> -    cp node $out/lib/codegraph/node
> +    ln -s ${lib.getExe nodejs_24} $out/lib/codegraph/node

```suggestion
    ln -s ${lib.getExe nodejs-slim} $out/lib/codegraph/node
```
