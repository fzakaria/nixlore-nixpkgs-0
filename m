From: "Moraxyc" <Moraxyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] siyuan: support darwin
Date: Wed, 20 May 2026 08:45:40 +0000
Message-ID: <521546.rc3272479908@nixpkgs.nixlore.dev>
In-Reply-To: <521546.rc3272238194@nixpkgs.nixlore.dev>
References: <521546@nixpkgs.nixlore.dev> <521546.rc3272238194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521546#discussion_r3272479908
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/si/siyuan/package.nix b/pkgs/by-name/si/siyuan/package.nix
> @@ -114,26 +115,42 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>      runHook preInstall
> +  ''
> +  + lib.optionalString isDarwin ''
> +    mkdir -p $out/Applications $out/bin
> +
> +    cp -R build/mac*/*.app $out/Applications/SiYuan.app
>  
> +    ln -s "$out/Applications/SiYuan.app/Contents/MacOS/SiYuan" "$out/bin/siyuan"

`open Foo.app` launches the app through `macOS Launch Services`, just like double-clicking it in finder. Calling the binary via `makeWrapper` may work, but it bypasses some of the `.app` bundle semantics. 

Another difference is that running the binary directly lets us see the log output, while `open` does not.
