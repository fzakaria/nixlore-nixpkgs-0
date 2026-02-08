From: "HigherOrderLogic" <HigherOrderLogic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] czkawka: Fix Krokiet GUI startup on Wayland
Date: Sun, 08 Feb 2026 13:54:21 +0000
Message-ID: <487201.rc2779298424@nixpkgs.nixlore.dev>
In-Reply-To: <487201.rc2774179773@nixpkgs.nixlore.dev>
References: <487201@nixpkgs.nixlore.dev> <487201.rc2774179773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487201#discussion_r2779298424
X-GitHub-Login: HigherOrderLogic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cz/czkawka/package.nix b/pkgs/by-name/cz/czkawka/package.nix
> @@ -67,6 +75,19 @@ let
>        install -Dm444 -t $out/share/metainfo data/com.github.qarmin.czkawka.metainfo.xml
>      '';
>  
> +    preFixup = ''
> +      gappsWrapperArgs+=(
> +        --prefix LD_LIBRARY_PATH : "${
> +          lib.makeLibraryPath [

The `dlopen` happens at very deep inside `wayland-rs` library and I dont think it's ideal to patch this.

Another option is to set build flags, something like:

```nix
  env.RUSTFLAGS = "-C link-arg=-Wl,-rpath,${lib.makeLibraryPath [wayland libxkbcommon libGL fontconfig]}";
```
