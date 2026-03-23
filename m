From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lovr: init 0.18.0.
Date: Mon, 23 Mar 2026 08:16:12 +0000
Message-ID: <502466.rc2973502239@nixpkgs.nixlore.dev>
In-Reply-To: <502466.patch.c49eca2c55b3@nixpkgs.nixlore.dev>
References: <502466@nixpkgs.nixlore.dev> <502466.patch.c49eca2c55b3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502466#discussion_r2973502239
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lo/lovr/package.nix b/pkgs/by-name/lo/lovr/package.nix
> @@ -0,0 +1,148 @@
> [...]
> +    for f in $out/lib/lib*.so*; do
> +      if [ -f "$f" ] && ! [ -L "$f" ]; then
> +        patchelf --set-rpath "${lib.makeLibraryPath runtimeLibs}:$out/lib" "$f" 2>/dev/null || true
> +      fi
> +    done
> +
> +    # Wrap the binary so dlopen can find vulkan, audio backends, etc.
> +    makeWrapper $out/bin/lovr-unwrapped $out/bin/lovr \

Can likely drop the unwrapped suffix if we put it in libexec/lovr. Also not sure how necessary LD_LIBRARY_PATH becomes with autoPatchelfHook
