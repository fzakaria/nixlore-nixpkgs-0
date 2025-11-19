From: "Nyxonios" <Nyxonios@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sdl3-shadercross: init at 0-unstable-2025-09-18
Date: Wed, 19 Nov 2025 19:16:19 +0000
Message-ID: <461163.rc2543253850@nixpkgs.nixlore.dev>
In-Reply-To: <461163.rc2534580724@nixpkgs.nixlore.dev>
References: <461163@nixpkgs.nixlore.dev> <461163.rc2534580724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461163#discussion_r2543253850
X-GitHub-Login: Nyxonios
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

> Do you know why the rpath is needed on Darwin but not on Linux?

Not really I just know it does not work without adding it.
