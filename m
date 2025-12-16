From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openscad: do not remove CLI for Darwin
Date: Tue, 16 Dec 2025 00:51:07 +0000
Message-ID: <471126.rc2621314529@nixpkgs.nixlore.dev>
In-Reply-To: <471126.patch.994a1d85fdb7@nixpkgs.nixlore.dev>
References: <471126@nixpkgs.nixlore.dev> <471126.patch.994a1d85fdb7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471126#discussion_r2621314529
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openscad/package.nix b/pkgs/by-name/op/openscad/package.nix
> @@ -168,7 +168,10 @@ stdenv.mkDerivation rec {
>    postInstall = lib.optionalString stdenv.hostPlatform.isDarwin ''
>      mkdir $out/Applications
>      mv $out/bin/*.app $out/Applications
> -    rmdir $out/bin || true
> +    ln \
> +      -s \
> +      "$out/Applications/OpenSCAD.app/Contents/MacOS/OpenSCAD" \
> +      "$out/bin/openscad"

```suggestion
    ln -s "$out/Applications/OpenSCAD.app/Contents/MacOS/OpenSCAD" "$out/bin/openscad"
```
