From: "ravenjoad" <ravenjoad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] triangle: init at 1.6 and octavePackages.femoctave: init at 2.1.8
Date: Fri, 19 Jun 2026 15:23:48 +0000
Message-ID: <499569.rc3443360350@nixpkgs.nixlore.dev>
In-Reply-To: <499569.patch.7b2925d1013d@nixpkgs.nixlore.dev>
References: <499569@nixpkgs.nixlore.dev> <499569.patch.7b2925d1013d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499569#discussion_r3443360350
X-GitHub-Login: ravenjoad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tr/triangle/package.nix b/pkgs/by-name/tr/triangle/package.nix
> @@ -0,0 +1,66 @@
> [...]
> +  buildInputs = lib.optional stdenv.hostPlatform.isLinux libx11;
> +
> +  patches = lib.optional stdenv.hostPlatform.isLinux ./showme.c-font-patch.patch;
> +
> +  # Old K&R-style function declarations
> +  NIX_CFLAGS_COMPILE = [ ] ++ lib.optional stdenv.hostPlatform.isLinux "-DLINUX";
> +
> +  buildPhase = ''

Is there a reason we are not using the included `makefile` here?
