From: "eilvelia" <eilvelia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] filen-cli: 0.0.34 -> 0.0.36
Date: Sat, 21 Mar 2026 12:40:02 +0000
Message-ID: <501828.rc2969541191@nixpkgs.nixlore.dev>
In-Reply-To: <501828.patch.5a5e5aa877b2@nixpkgs.nixlore.dev>
References: <501828@nixpkgs.nixlore.dev> <501828.patch.5a5e5aa877b2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501828#discussion_r2969541191
X-GitHub-Login: eilvelia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fi/filen-cli/package.nix b/pkgs/by-name/fi/filen-cli/package.nix
> @@ -1,83 +1,140 @@
> [...]
> +
> +    wrapProgram $out/bin/filen \
> +      --prefix LD_LIBRARY_PATH : "${lib.makeLibraryPath [ stdenv.cc.cc ]}"
> +
>      runHook postInstall
>    '';
>  
> +  dontStrip = true;

```suggestion
  # strip removes the JS bundle from the binary
  dontStrip = true;
```
