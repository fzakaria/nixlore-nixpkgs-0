From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arduino-core-unwrapped: refactor, add strictDeps, structuredAttrs
Date: Thu, 04 Jun 2026 21:48:17 +0000
Message-ID: <528139.rc3359084911@nixpkgs.nixlore.dev>
In-Reply-To: <528139.patch.36e4bf6c0b3a@nixpkgs.nixlore.dev>
References: <528139@nixpkgs.nixlore.dev> <528139.patch.36e4bf6c0b3a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528139#discussion_r3359084911
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ar/arduino-core-unwrapped/package.nix b/pkgs/by-name/ar/arduino-core-unwrapped/package.nix
> @@ -39,263 +39,265 @@
> [...]
> 
> -    # avrdude_bin is linked against libtinfo.so.5
> -    mkdir $out/lib/
> -    ln -s ${lib.makeLibraryPath [ ncurses5 ]}/libtinfo.so.5 $out/lib/libtinfo.so.5
> +    preFixup = ''
> +      for file in $(find $out -type f \( -perm /0111 -o -name \*.so\* \) ); do
> +        patchelf --set-interpreter "$(cat $NIX_CC/nix-support/dynamic-linker)" "$file" || true
> +        patchelf --set-rpath ${finalAttrs.rpath}:$out/lib $file || true

Again, it seems like this is something the autopatchelf script can do.
