From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] code-server: 4.91.1 -> 4.115.0
Date: Sat, 07 Mar 2026 21:46:40 +0000
Message-ID: <486785.rc2900632443@nixpkgs.nixlore.dev>
In-Reply-To: <486785.patch.ac72964e813c@nixpkgs.nixlore.dev>
References: <486785@nixpkgs.nixlore.dev> <486785.patch.ac72964e813c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486785#discussion_r2900632443
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/code-server/package.nix b/pkgs/by-name/co/code-server/package.nix
> @@ -10,52 +10,52 @@
> [...]
> -  patchEsbuild = path: version: ''
> +  patchEsbuild = path: version: esbuildPkg: ''
>      mkdir -p ${path}/node_modules/esbuild/bin
>      jq "del(.scripts.postinstall)" ${path}/node_modules/esbuild/package.json | sponge ${path}/node_modules/esbuild/package.json
> -    sed -i 's/${version}/${esbuild'.version}/g' ${path}/node_modules/esbuild/lib/main.js
> -    ln -s -f ${esbuild'}/bin/esbuild ${path}/node_modules/esbuild/bin/esbuild
> +    sed -i 's/${version}/${esbuildPkg.version}/g' ${path}/node_modules/esbuild/lib/main.js
> +    ln -s -f ${esbuildPkg}/bin/esbuild ${path}/node_modules/esbuild/bin/esbuild

```suggestion
    ln -s -f ${lib.getExe esbuild'} ${path}/node_modules/esbuild/bin/esbuild
```
