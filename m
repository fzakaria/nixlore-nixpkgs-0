From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] autoupnp: init at 0.5.1
Date: Sat, 25 Oct 2025 03:30:47 +0000
Message-ID: <454205.rc2462406109@nixpkgs.nixlore.dev>
In-Reply-To: <454205.patch.980873322d12@nixpkgs.nixlore.dev>
References: <454205@nixpkgs.nixlore.dev> <454205.patch.980873322d12@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454205#discussion_r2462406109
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/au/autoupnp/package.nix b/pkgs/by-name/au/autoupnp/package.nix
> @@ -0,0 +1,56 @@
> [...]
> +  postInstall = ''
> +    # 1) patch shebangs in installed scripts
> +    patchShebangs "$out/bin"
> +
> +    # 2) teach the wrapper to LD_PRELOAD the absolute .so path
> +    #    Only change the line that actually appends to LD_PRELOAD.
> +    substituteInPlace "$out/bin/autoupnp" \
> +      --replace "set -- libautoupnp.so" "set -- $out/lib/libautoupnp.so"

```suggestion
      --replace-fail "set -- libautoupnp.so" "set -- $out/lib/libautoupnp.so"
```
