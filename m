From: "Hythera" <Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] networkmanager-sstp: 1.3.2 -> 1.3.3
Date: Mon, 07 Dec 2026 18:36:25 +0000
Message-ID: <598690.rc4830202286@nixpkgs.nixlore.dev>
In-Reply-To: <598690.rc4829147520@nixpkgs.nixlore.dev>
References: <598690@nixpkgs.nixlore.dev> <598690.rc4829147520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598690#discussion_r4830202286
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/networkmanager-sstp/package.nix b/pkgs/by-name/ne/networkmanager-sstp/package.nix
> @@ -69,11 +70,11 @@ stdenv.mkDerivation rec {
> [...]
>    configureFlags = [
> -    "--with-gnome=${lib.boolToYesNo withGnome}"
>      "--with-gtk4=${lib.boolToYesNo withGnome}"
>      "--with-pppd-plugin-dir=$(out)/lib/pppd/2.5.0"
>      "--enable-absolute-paths"
> -  ];
> +  ]
> +  ++ (lib.optionals (!withGnome) [ "--without-gnome" ]);

Leftover from testing, removed.
