From: "JamieMagee" <JamieMagee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] dotnet: february 2026 releases
Date: Tue, 17 Feb 2026 04:08:56 +0000
Message-ID: <489952.rc2814883608@nixpkgs.nixlore.dev>
In-Reply-To: <489952.patch.cfae040bb0ba@nixpkgs.nixlore.dev>
References: <489952@nixpkgs.nixlore.dev> <489952.patch.cfae040bb0ba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489952#discussion_r2814883608
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/dotnet/vmr.nix b/pkgs/development/compilers/dotnet/vmr.nix
> @@ -142,7 +142,13 @@ stdenv.mkDerivation {
> [...]
>        ./fix-aspnetcore-portable-build.patch
>        ./vmr-compiler-opt-v8.patch
> -    ];
> +    ]
> +    ++ lib.optionals (lib.versionAtLeast version "11") (
> +      [
> +        ./fix-skiperroronprebuilts.patch
> +      ]

Temporary for preview?
