From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lovr: init 0.18.0.
Date: Mon, 23 Mar 2026 08:14:28 +0000
Message-ID: <502466.rc2973495432@nixpkgs.nixlore.dev>
In-Reply-To: <502466.patch.c49eca2c55b3@nixpkgs.nixlore.dev>
References: <502466@nixpkgs.nixlore.dev> <502466.patch.c49eca2c55b3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502466#discussion_r2973495432
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lo/lovr/package.nix b/pkgs/by-name/lo/lovr/package.nix
> @@ -0,0 +1,148 @@
> [...]
> +
> +    cp bin/lovr $out/bin/lovr-unwrapped
> +    for f in bin/lib*.so*; do
> +      cp "$f" $out/lib/
> +    done
> +
> +    # Copy plugin modules (e.g. http.so, enet.so) next to the executable
> +    # where LOVR's libLoader expects to find them via dlopen.

Does it really look next to the binary? If so we should put the unwrapped binary in $out/libexec/lovr
