From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] _cuda.lib.allowUnfreeCudaPredicate: handle compound licenses
Date: Sun, 09 Aug 2026 12:01:35 +0000
Message-ID: <550208.rc3743710045@nixpkgs.nixlore.dev>
In-Reply-To: <550208.rc3737549315@nixpkgs.nixlore.dev>
References: <550208@nixpkgs.nixlore.dev> <550208.rc3737549315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550208#discussion_r3743710045
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/cuda-modules/_cuda/lib/cuda.nix b/pkgs/development/cuda-modules/_cuda/lib/cuda.nix
> @@ -119,9 +119,11 @@
>          lib.licenses.nvidiaCuda.shortName
>        ]
>        ++ lib.map (license: license.shortName) (lib.attrValues _cuda.lib.licenses);
> +      flattenLicense =
> +        license: if license ? licenses then lib.concatMap flattenLicense license.licenses else [ license ];

We can probably use containsLicenses or evaluateProperty, let me try around a bit with them.
