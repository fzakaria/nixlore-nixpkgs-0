From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gophernicus: init at 3.1.1 with nixos module
Date: Mon, 20 Oct 2025 02:36:36 +0000
Message-ID: <443747.rc2443678729@nixpkgs.nixlore.dev>
In-Reply-To: <443747.rc2443586292@nixpkgs.nixlore.dev>
References: <443747@nixpkgs.nixlore.dev> <443747.rc2443586292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443747#discussion_r2443678729
X-GitHub-Login: h7x4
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

I thought the `-i` flag was weird on bsd sed? Is the gnu variant included in darwin's stdenv by default now?
