From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] amule: 2.3.3 -> 3.0.0; amule-cmd: init at 3.0.0
Date: Thu, 18 Jun 2026 15:38:36 +0000
Message-ID: <530259.rc3437079459@nixpkgs.nixlore.dev>
In-Reply-To: <530259.patch.25750c3f1118@nixpkgs.nixlore.dev>
References: <530259@nixpkgs.nixlore.dev> <530259.patch.25750c3f1118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530259#discussion_r3437079459
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/am/amule/package.nix b/pkgs/by-name/am/amule/package.nix
> @@ -3,94 +3,135 @@
> [...]
>      pkg-config
> -  ];
> +  ]
> +  ++ lib.optional (stdenv.hostPlatform.isDarwin && (monolithic || client)) python3;
> +
> +  postPatch =
> +    # Apple's plutil saves plists atomically through Foundation, which needs
> +    # a per-user temporary directory that nix build users do not have.

there is no equvalent to `$XDG_RUNTIME_DIR/` for nix that mac `plutil` could take advantage of ?
