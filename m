From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sdl3-shadercross: init at 0-unstable-2025-09-18
Date: Mon, 17 Nov 2025 15:41:43 +0000
Message-ID: <461163.rc2534580724@nixpkgs.nixlore.dev>
In-Reply-To: <461163.patch.6095f1ebd404@nixpkgs.nixlore.dev>
References: <461163@nixpkgs.nixlore.dev> <461163.patch.6095f1ebd404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461163#discussion_r2534580724
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sd/sdl3-shadercross/package.nix b/pkgs/by-name/sd/sdl3-shadercross/package.nix
> @@ -0,0 +1,79 @@
> [...]
> +    ${lib.optionalString stdenv.hostPlatform.isDarwin ''
> +      for prog in $out/bin/*; do
> +        if [[ -f "$prog" ]]; then
> +          install_name_tool -add_rpath $lib/lib "$prog"
> +        fi
> +      done
> +    ''}
> +  '';

Do you know why the rpath is needed on Darwin but not on Linux?

No need to copy the libs to the same directory and no need to loop over a single binary.
```suggestion
  postFixup = lib.optionalString stdenv.hostPlatform.isDarwin ''
     install_name_tool -add_rpath "${lib.getLib directx-shader-compiler}/lib/" $out/bin/shadercross
  '';
```
