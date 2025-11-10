From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] http-nu: init at 0.5.0
Date: Mon, 10 Nov 2025 04:47:29 +0000
Message-ID: <458947.rc2508699604@nixpkgs.nixlore.dev>
In-Reply-To: <458947.patch.182ca73786c0@nixpkgs.nixlore.dev>
References: <458947@nixpkgs.nixlore.dev> <458947.patch.182ca73786c0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458947#discussion_r2508699604
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ht/http-nu/package.nix b/pkgs/by-name/ht/http-nu/package.nix
> @@ -0,0 +1,50 @@
> [...]
> +  ];
> +
> +  env = lib.optionalAttrs stdenv.hostPlatform.isDarwin {
> +    LIBCLANG_PATH = "${llvmPackages.libclang.lib}/lib";
> +  };
> +
> +  # Tests fail in sandbox due to file system and network access requirements
> +  doCheck = false;

Do all tests require network access?  If not, we should only disable the ones that do.
