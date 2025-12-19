From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ipopt: add optional dependencies back
Date: Fri, 19 Dec 2025 22:11:24 +0000
Message-ID: <472511.rc2636440472@nixpkgs.nixlore.dev>
In-Reply-To: <472511.rc2636420394@nixpkgs.nixlore.dev>
References: <472511@nixpkgs.nixlore.dev> <472511.rc2636420394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472511#discussion_r2636440472
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ip/ipopt/package.nix b/pkgs/by-name/ip/ipopt/package.nix
> @@ -40,17 +42,18 @@ stdenv.mkDerivation rec {
> [...]
> -    mumps
> -    spral
> -    libamplsolver
> -  ];
> +  ]
> +  ++ lib.optional enableAMPL libamplsolver
> +  ++ lib.optional enableMUMPS mumps
> +  ++ lib.optional enableSPRAL spral;

Since we can't avoid hydra rebuild due to the change in orders of outputs, just leave it unchanged. I will approve for this once nixpkgs-review -p ipopt happy.
