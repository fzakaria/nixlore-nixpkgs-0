From: "mmlb" <mmlb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] setserial: undrop, adopt and fix build
Date: Sat, 13 Dec 2025 16:12:30 +0000
Message-ID: <469970.rc2616390454@nixpkgs.nixlore.dev>
In-Reply-To: <469970.rc2615955369@nixpkgs.nixlore.dev>
References: <469970@nixpkgs.nixlore.dev> <469970.rc2615955369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469970#discussion_r2616390454
X-GitHub-Login: mmlb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/se/setserial/package.nix b/pkgs/by-name/se/setserial/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +
> +  preInstall = ''mkdir -p "$out/bin" "$out/share/man/man8"'';
> +
> +  meta = {
> +    description = "Serial port configuration utility";
> +    platforms = lib.platforms.linux;
> +    license = lib.licenses.gpl2Only;
> +    maintainers = [ lib.maintainers.mmlb ];

This wasn't necessary since there's only one binary in `bin/` so I dropped it, less code to maintain.
