From: "kilyanni" <kilyanni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wasmer: 5.0.4 -> 7.1.0, add v8 support
Date: Tue, 05 May 2026 23:46:44 +0000
Message-ID: <516705.rc3192202668@nixpkgs.nixlore.dev>
In-Reply-To: <516705.rc3192096588@nixpkgs.nixlore.dev>
References: <516705@nixpkgs.nixlore.dev> <516705.rc3192096588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516705#discussion_r3192202668
X-GitHub-Login: kilyanni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wa/wasmer/package.nix b/pkgs/by-name/wa/wasmer/package.nix
> @@ -1,61 +1,155 @@
> [...]
> +    };
> +
> +  postInstall = lib.optionalString stdenv.hostPlatform.isDarwin ''
> +    install -Dm755 target/release/libwasmer.dylib $out/lib/libwasmer.dylib
> +    if pc="$(WASMER_DIR="" target/release/wasmer config --pkg-config 2>/dev/null)"; then
> +      mkdir -p "$out/lib/pkgconfig"
> +      printf '%s\n' "$pc" > "$out/lib/pkgconfig/wasmer.pc"
> +    fi

Ah right sorry, I misremembered
Yeah it broke

The errors are in the hidden nixpkgs-review-gha comments; here the specific one:

```
if pc="$(target/release/wasmer config --pkg-config 2>/dev/null)"; then 
  echo "$pc" | install -Dm644 /dev/stdin "/nix/store/3z902zc06hhavxrdw8hh1lkydq9l7i0m-wasmer-7.1.0"/lib/pkgconfig/wasmer.pc; 
else 
  echo 1>&2 "WASMER_INSTALL_PREFIX was not set during build, not installing wasmer.pc"; 
fi

install: skipping file '/dev/stdin', as it was replaced while being copied

make: *** [Makefile:979: install-pkgconfig] Error 1
```
I have no idea why they do `echo | install /dev/stdin` ^^'

I don't have a darwin machine to debug with, so I fixed it a bit crudely maybe
