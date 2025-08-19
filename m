From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Get julia working on aarch64-darwin (redux)
Date: Tue, 19 Aug 2025 21:11:45 +0000
Message-ID: <434986.rc2286344992@nixpkgs.nixlore.dev>
In-Reply-To: <434986.patch.c43e88b708ed@nixpkgs.nixlore.dev>
References: <434986@nixpkgs.nixlore.dev> <434986.patch.c43e88b708ed@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434986#discussion_r2286344992
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/julia/generic.nix b/pkgs/development/compilers/julia/generic.nix
> @@ -72,17 +83,41 @@ stdenv.mkDerivation rec {
> [...]
>      for file in libcurl.so libgmpxx.so libmpfr.so; do
>        patchelf --shrink-rpath --allowed-rpath-prefixes ${builtins.storeDir} "$out/lib/julia/$file"
>      done
>    '';
> 
> +  postFixup = lib.optionalString stdenv.hostPlatform.isDarwin ''
> +    # Create entitlements for JIT compilation
> +    cat > julia.entitlements << 'EOF'

Maybe keep this as a separate file, heredoc is harder to read and thus harder to maintain.
