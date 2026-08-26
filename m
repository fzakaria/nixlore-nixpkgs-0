From: "rachalaraj" <rachalaraj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitcomet: clean up expression and add longDescription
Date: Wed, 26 Aug 2026 06:34:33 +0000
Message-ID: <556616.rc3860210203@nixpkgs.nixlore.dev>
In-Reply-To: <556616.rc3859737453@nixpkgs.nixlore.dev>
References: <556616@nixpkgs.nixlore.dev> <556616.rc3859737453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556616#discussion_r3860210203
X-GitHub-Login: rachalaraj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/gitcomet/package.nix b/pkgs/by-name/gi/gitcomet/package.nix
> @@ -34,8 +33,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
>  
>    cargoHash = "sha256-L/UXaXC1zymbNfv7SGmOYSvUy/767mAWqL+3jwJwWcE=";
>  
> -  cargoDepsName = finalAttrs.pname;
> -
> +  # Upstream's .cargo/config.toml sets Windows MSVC linkers and
> +  # -Ctarget-cpu=x86-64-v3, which would override nixpkgs' baseline x86_64.

No. Nix does not set a CPU architecture. Builds use the default target, which is the generic x86-64 baseline.

This is on purpose. Hydra builds the package once and shares it with everyone through the binary cache. Some of those machines have old CPUs. A build with -Ctarget-cpu=x86-64-v3 can cause SIGILL on those machines.

https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/by-name/ze/zed-editor/package.nix#L118
