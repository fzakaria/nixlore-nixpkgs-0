From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pyrite64: init at 0.1.0
Date: Mon, 09 Mar 2026 22:53:54 +0000
Message-ID: <491581.rc2908354599@nixpkgs.nixlore.dev>
In-Reply-To: <491581.patch.26d9469a5abe@nixpkgs.nixlore.dev>
References: <491581@nixpkgs.nixlore.dev> <491581.patch.26d9469a5abe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491581#discussion_r2908354599
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/py/pyrite64/package.nix b/pkgs/by-name/py/pyrite64/package.nix
> @@ -0,0 +1,149 @@
> [...]
> +    install -Dm755 pyrite64 -t "$out/share/pyrite64"
> +    cp -r "$src/data" "$out/share/pyrite64/data"
> +    cp -r "$src/n64"  "$out/share/pyrite64/n64"
> +
> +    makeWrapper "$out/share/pyrite64/pyrite64" "$out/bin/pyrite64" \
> +      --chdir "$out/share/pyrite64" \
> +      --prefix LD_LIBRARY_PATH : "${
> +        lib.makeLibraryPath [

Please reduce ld library path to a bare minimum and use patchelf if necessary.
