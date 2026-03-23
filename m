From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lovr: init 0.18.0.
Date: Mon, 23 Mar 2026 08:22:08 +0000
Message-ID: <502466.rc2973526869@nixpkgs.nixlore.dev>
In-Reply-To: <502466.patch.c49eca2c55b3@nixpkgs.nixlore.dev>
References: <502466@nixpkgs.nixlore.dev> <502466.patch.c49eca2c55b3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502466#discussion_r2973526869
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lo/lovr/package.nix b/pkgs/by-name/lo/lovr/package.nix
> @@ -0,0 +1,148 @@
> [...]
> +    # Patch plugin modules so they don't reference /build/
> +    for f in $out/bin/*.so; do
> +      patchelf --set-rpath "${lib.makeLibraryPath runtimeLibs}:$out/lib" "$f" 2>/dev/null || true
> +    done
> +
> +    for f in $out/lib/lib*.so*; do
> +      if [ -f "$f" ] && ! [ -L "$f" ]; then
> +        patchelf --set-rpath "${lib.makeLibraryPath runtimeLibs}:$out/lib" "$f" 2>/dev/null || true

Are there instances of this that fail? Not sure if we should be eating errors from this
