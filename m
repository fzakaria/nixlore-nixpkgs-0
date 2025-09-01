From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pbc: init at 1.0.0
Date: Mon, 01 Sep 2025 13:43:25 +0000
Message-ID: <439102.rc2314005458@nixpkgs.nixlore.dev>
In-Reply-To: <439102.patch.87c2d6a4f689@nixpkgs.nixlore.dev>
References: <439102@nixpkgs.nixlore.dev> <439102.patch.87c2d6a4f689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439102#discussion_r2314005458
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pb/pbc/package.nix b/pkgs/by-name/pb/pbc/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +  pname = "pbc";
> +  version = "1.0.0";
> +
> +  src = fetchurl {
> +    url = "https://crypto.stanford.edu/pbc/files/${finalAttrs.pname}-${finalAttrs.version}.tar.gz";
> +    hash = "sha256-GCdaNnKDB3uv419EMgBJnjsZxKN1SVPaKhsvDWtZItw=";
> +  };
> +

another common practive is to separate .so and headers into $out and $dev outputs respectively
```suggestion
  outputs = [
    "out"
    "dev"
  ];
```
