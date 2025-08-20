From: "thomasjm" <thomasjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Get julia working on aarch64-darwin (redux)
Date: Wed, 20 Aug 2025 01:11:02 +0000
Message-ID: <434986.rc2286736805@nixpkgs.nixlore.dev>
In-Reply-To: <434986.rc2286344992@nixpkgs.nixlore.dev>
References: <434986@nixpkgs.nixlore.dev> <434986.rc2286344992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434986#discussion_r2286736805
X-GitHub-Login: thomasjm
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

Okay, moved to separate file.

I'm not sure yet why it doesn't work out of the box. This might have something to do with @samestep 's observation that there are a bunch of codesign errors during the build process.

I was able to verify by looking at system logs that without this extra codesign step, Julia is immediately killed with a message about it being improperly signed.

Still trying to figure out a good solution here.
