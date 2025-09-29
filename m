From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] chez: Use Nixpkgs deps, make more cross-compatible
Date: Mon, 29 Sep 2025 13:16:05 +0000
Message-ID: <444854.rc2387921137@nixpkgs.nixlore.dev>
In-Reply-To: <444854.patch.876223d2edff@nixpkgs.nixlore.dev>
References: <444854@nixpkgs.nixlore.dev> <444854.patch.876223d2edff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444854#discussion_r2387921137
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ch/chez/package.nix b/pkgs/by-name/ch/chez/package.nix
> @@ -1,69 +1,107 @@
> [...]
> +    "--installprefix=${placeholder "out"}"
> +    "--installman=${placeholder "out"}/share/man"
> +    "--enable-libffi"
> +    "CC_FOR_BUILD=cc"
> +    # Use Nixpkgs dependencies
> +    "ZUO=zuo"
> +    "ZLIB=${zlib}/lib/libz.so"
> +    "LZ4=${lz4.lib}/lib/liblz4.so"

Either we use the variable for the shared object file system extension
