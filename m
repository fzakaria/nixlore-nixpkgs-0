From: "KirisameLonnet" <KirisameLonnet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] kdePackages: enable macOS builds for KDE Connect and frameworks
Date: Sat, 17 Jan 2026 14:17:23 +0000
Message-ID: <481022.rc2701175498@nixpkgs.nixlore.dev>
In-Reply-To: <481022.rc2701119390@nixpkgs.nixlore.dev>
References: <481022@nixpkgs.nixlore.dev> <481022.rc2701119390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481022#discussion_r2701175498
X-GitHub-Login: KirisameLonnet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/kde/frameworks/kwallet/default.nix b/pkgs/kde/frameworks/kwallet/default.nix
> @@ -17,6 +19,12 @@ mkKdeDerivation {
> [...]
>      libsecret
> +  ]
> +  ++ lib.optionals (!stdenv.hostPlatform.isDarwin) [
>      kdoctools
>    ];
> +
> +  extraCmakeFlags = lib.optionals stdenv.hostPlatform.isDarwin [
> +    "-DBUILD_KWALLET_QUERY=OFF"

same fixed
