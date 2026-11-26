From: "ap-1" <ap-1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] garage-webadmin: init at v0.2.3
Date: Thu, 26 Nov 2026 05:54:37 +0000
Message-ID: <593395.rc4704411340@nixpkgs.nixlore.dev>
In-Reply-To: <593395.patch.5f63715c7e25@nixpkgs.nixlore.dev>
References: <593395@nixpkgs.nixlore.dev> <593395.patch.5f63715c7e25@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593395#discussion_r4704411340
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ga/garage-webadmin/package.nix b/pkgs/by-name/ga/garage-webadmin/package.nix
> @@ -0,0 +1,47 @@
> [...]
> +    runHook preInstall
> +    cp -r dist $out
> +    runHook postInstall
> +  '';
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  __structuredAttrs = true;

```suggestion
  __structuredAttrs = true;
  
  # https://github.com/cyyynthia/vite-plugin-magical-svg/pull/35
  preBuild = ''
    substituteInPlace node_modules/vite-plugin-magical-svg/dist/index.js \
      --replace-fail \
        'await transformRefs(asset.xml.svg, async (ref, isFile) => {' \
        'if (asset.xml.svg["#sprite"]) asset.xml.svg.$$.sort((a, b) => a.$.id.localeCompare(b.$.id)); await transformRefs(asset.xml.svg, async (ref, isFile) => {'
  '';
```
to make the build reproducible

we can drop this once my PR to `vite-plugin-magical-svg` gets merged and `garage-webadmin` updates that dep
