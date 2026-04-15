From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] igf: init at 1.1.2
Date: Wed, 15 Apr 2026 12:28:18 +0000
Message-ID: <504271.rc3086411607@nixpkgs.nixlore.dev>
In-Reply-To: <504271.patch.40eb3c1e665f@nixpkgs.nixlore.dev>
References: <504271@nixpkgs.nixlore.dev> <504271.patch.40eb3c1e665f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504271#discussion_r3086411607
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ig/igf/package.nix b/pkgs/by-name/ig/igf/package.nix
> @@ -0,0 +1,167 @@
> [...]
> +
> +  postPatch = ''
> +    # The published npm tarball omits the lockfile, but the dependency graph is still defined upstream.
> +    cp ${grapefruitSrc}/package-lock.json package-lock.json
> +
> +    mkdir -p externals/radare/r2hermes.wasm/dist
> +    cp -r ${grapefruitSrc}/externals/radare/r2hermes.wasm/. externals/radare/r2hermes.wasm/
> +    install -Dm644 gui/dist/hbc.wasm externals/radare/r2hermes.wasm/dist/hbc.wasm

```suggestion
    install -Dm444 gui/dist/hbc.wasm externals/radare/r2hermes.wasm/dist/hbc.wasm
```
