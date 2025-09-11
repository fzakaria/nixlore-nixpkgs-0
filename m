From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wa-crypt-tools: init at 0.1.0
Date: Thu, 11 Sep 2025 16:06:41 +0000
Message-ID: <441555.rc2341612153@nixpkgs.nixlore.dev>
In-Reply-To: <441555.rc2341601474@nixpkgs.nixlore.dev>
References: <441555@nixpkgs.nixlore.dev> <441555.rc2341601474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441555#discussion_r2341612153
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wa/wa-crypt-tools/package.nix b/pkgs/by-name/wa/wa-crypt-tools/package.nix
> @@ -0,0 +1,44 @@
> [...]
> +    python3Packages.pycryptodomex
> +    python3Packages.protobuf
> +    python3Packages.setuptools-scm
> +  ];
> +
> +  postPatch = ''
> +    substituteInPlace pyproject.toml \
> +      --replace-fail "protobuf >= 5.27.3,< 5.28.0" "protobuf"

maybe use [`protobuf5`](https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/development/python-modules/protobuf/5.nix) instead? you'd still need this patch (it's 5.29 currently in Nixpkgs), but at least you'll ensure the major version matches
