From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gophernicus: init at 3.1.1 with nixos module
Date: Sun, 04 Jan 2026 16:39:46 +0000
Message-ID: <443747.rc2659784350@nixpkgs.nixlore.dev>
In-Reply-To: <443747.rc2443586292@nixpkgs.nixlore.dev>
References: <443747@nixpkgs.nixlore.dev> <443747.rc2443586292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443747#discussion_r2659784350
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/gophernicus/package.nix b/pkgs/by-name/go/gophernicus/package.nix
> @@ -0,0 +1,80 @@
> [...]
> +
> +    substituteInPlace src/gophernicus.h \
> +      --replace-fail 'SAFE_PATH    "/usr/bin:/bin"' 'SAFE_PATH    "/usr/bin:/bin:/run/gophernicus/bin"'
> +
> +    ${lib.optionalString stdenv.hostPlatform.isDarwin ''
> +      ${lib.getExe gnused} -E -i '/^\s+(chown|chmod)/d' Makefile.in
> +    ''}
> +  '';

I hope the gnu variant is used in the darwin stdenv as otherwise lots of things are broken 😅
