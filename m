From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] pi-coding-agent: build with bun
Date: Sat, 05 Sep 2026 07:35:19 +0000
Message-ID: <558575.rc3939883359@nixpkgs.nixlore.dev>
In-Reply-To: <558575.patch.c7f7cc588758@nixpkgs.nixlore.dev>
References: <558575@nixpkgs.nixlore.dev> <558575.patch.c7f7cc588758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558575#discussion_r3939883359
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pi/pi-coding-agent/package.nix b/pkgs/by-name/pi/pi-coding-agent/package.nix
> @@ -66,6 +68,19 @@ buildNpmPackage (finalAttrs: {
> [...]
> +    pushd packages/coding-agent
> +    bun build --compile --no-compile-autoload-bunfig --target=${
> +      if stdenvNoCC.hostPlatform.isDarwin then
> +        if stdenvNoCC.hostPlatform.isAarch64 then "bun-darwin-arm64" else "bun-darwin-x64"
> +      else if stdenvNoCC.hostPlatform.isAarch64 then
> +        "bun-linux-arm64"
> +      else
> +        "bun-linux-x64-baseline"

This would be cleaner IMO (I think we can drop x86_64-darwin on master):

```suggestion
      {
        aarch64-darwin = "darwin-arm64";
        aarch64-linux = "linux-arm64";
        x86_64-linux = "linux-x64-baseline";
      }.${stdenvNoCC.hostPlatform.system}
```
