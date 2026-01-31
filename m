From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] various: use stdenv.mkDerivation instead of qt5.mkDerivation
Date: Sat, 31 Jan 2026 09:06:00 +0000
Message-ID: <483875.rc2749234257@nixpkgs.nixlore.dev>
In-Reply-To: <483875.rc2745983696@nixpkgs.nixlore.dev>
References: <483875@nixpkgs.nixlore.dev> <483875.rc2745983696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483875#discussion_r2749234257
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/psi-plus/default.nix b/pkgs/applications/networking/instant-messengers/psi-plus/default.nix
> @@ -66,7 +67,8 @@ mkDerivation rec {
>    ]
>    ++ lib.optionals enablePsiMedia [
>      pkg-config
> -  ];
> +  ]
> +  ++ [ wrapQtAppsHook ];

I think a few rebuilds are fine for refactors, of course a 0 rebuild means it's safer. We already lost 0 rebuilds after doing the deduplication in this PR.
(Somewhat related: here's a more extreme example of removing a `preConfigure = ""` that caused 500+ rebuilds: https://github.com/NixOS/nixpkgs/pull/479981#discussion_r2689884764)
