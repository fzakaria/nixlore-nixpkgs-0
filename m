From: "nimakalantar" <nimakalantar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lean-cli: init at 1.0.233
Date: Wed, 25 Nov 2026 19:23:16 +0000
Message-ID: <582912.rc4699784108@nixpkgs.nixlore.dev>
In-Reply-To: <582912.rc4567447398@nixpkgs.nixlore.dev>
References: <582912@nixpkgs.nixlore.dev> <582912.rc4567447398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582912#discussion_r4699784108
X-GitHub-Login: nimakalantar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/le/lean-cli/package.nix b/pkgs/by-name/le/lean-cli/package.nix
> @@ -0,0 +1,104 @@
> [...]
> +  };
> +
> +  build-system = [ python3Packages.setuptools ];
> +
> +  patches = [ ./modules-json-cache.patch ];
> +
> +  postPatch = ''
> +    cp ${modules-json} lean/modules-1.14.json

Same fix: both places use `${modules-json-name}` now.
