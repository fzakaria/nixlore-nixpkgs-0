From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] super-productivity: 18.5.0 -> 18.12.0
Date: Mon, 15 Jun 2026 16:58:13 +0000
Message-ID: <527809.rc3415171406@nixpkgs.nixlore.dev>
In-Reply-To: <527809.patch.48333596ce44@nixpkgs.nixlore.dev>
References: <527809@nixpkgs.nixlore.dev> <527809.patch.48333596ce44@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527809#discussion_r3415171406
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/su/super-productivity/package.nix b/pkgs/by-name/su/super-productivity/package.nix
> @@ -6,32 +6,48 @@
> [...]
>  
> -    postFetch = ''
> -      find $out -name package-lock.json -exec ${lib.getExe npm-lockfile-fix} -r {} \;
> -    '';
> +  wayland-idle-helper = rustPlatform.buildRustPackage {
> +    pname = "wayland-idle-helper";
> +    inherit version src;
> +    sourceRoot = "source/electron/wayland-idle-helper";

```suggestion
    sourceRoot = "${src.name}/electron/wayland-idle-helper";
```
