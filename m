From: "de11n" <de11n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ipopt: add optional dependencies back
Date: Fri, 19 Dec 2025 22:07:24 +0000
Message-ID: <472511.rc2636430925@nixpkgs.nixlore.dev>
In-Reply-To: <472511.rc2636420394@nixpkgs.nixlore.dev>
References: <472511@nixpkgs.nixlore.dev> <472511.rc2636420394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472511#discussion_r2636430925
X-GitHub-Login: de11n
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

The configure flags also changed order, so it will rebuild anyway. Though I could refactor to use something that is always in sorted order so we don't have to worry about it going forward?
