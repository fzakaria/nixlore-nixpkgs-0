From: "NooNameR" <NooNameR@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tracearr: init at 2.5.1
Date: Sun, 01 Mar 2026 11:25:56 +0000
Message-ID: <486972.rc2868858043@nixpkgs.nixlore.dev>
In-Reply-To: <486972.patch.09431a1de04d@nixpkgs.nixlore.dev>
References: <486972@nixpkgs.nixlore.dev> <486972.patch.09431a1de04d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486972#discussion_r2868858043
X-GitHub-Login: NooNameR
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tr/tracearr/package.nix b/pkgs/by-name/tr/tracearr/package.nix
> @@ -0,0 +1,93 @@
> [...]
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    mkdir -p $out/{lib/tracearr,bin}
> +    cp -r {node_modules,apps,packages,data} $out/lib/tracearr
> +    makeWrapper ${lib.getExe nodejs} $out/bin/tracearr \
> +      --add-flags $out/lib/tracearr/apps/server/dist/index.js \

FYI, you need to include version:
```bash
 --set-default APP_VERSION ${finalAttrs.version} \
  --set-default APP_TAG v${finalAttrs.version} \
```
