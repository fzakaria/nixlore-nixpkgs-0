From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nice-dcv-client: update to 2025.0.8846-1
Date: Sat, 29 Nov 2025 11:18:43 +0000
Message-ID: <465012.rc2572965802@nixpkgs.nixlore.dev>
In-Reply-To: <465012.patch.bc4d73b809d6@nixpkgs.nixlore.dev>
References: <465012@nixpkgs.nixlore.dev> <465012.patch.bc4d73b809d6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465012#discussion_r2572965802
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nice-dcv-client/package.nix b/pkgs/by-name/ni/nice-dcv-client/package.nix
> @@ -2,89 +2,119 @@
> [...]
> +
> +      mv usr/share $out/
> +      rm -rf $out/usr/share/doc
> +
> +      ${glib.dev}/bin/glib-compile-schemas $out/share/glib-2.0/schemas
> +
> +      # Fix the wrapper script paths.
> +      sed -i \

This is too brittle. Can you use `replaceVars` on a patch instead, to make this more robust? Example: https://github.com/NixOS/nixpkgs/blob/a7b62f2fdb7d06fcf01be5dc6e39510e4853b876/pkgs/by-name/pl/plymouth/package.nix#L47-L49
