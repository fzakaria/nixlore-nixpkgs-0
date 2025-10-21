From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libportal: remove darwin from platforms
Date: Tue, 21 Oct 2025 18:16:24 +0000
Message-ID: <454277.rc2449285928@nixpkgs.nixlore.dev>
In-Reply-To: <454277.patch.7d14d8c13fcd@nixpkgs.nixlore.dev>
References: <454277@nixpkgs.nixlore.dev> <454277.patch.7d14d8c13fcd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454277#discussion_r2449285928
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libportal/package.nix b/pkgs/by-name/li/libportal/package.nix
> @@ -91,6 +91,7 @@ stdenv.mkDerivation rec {
>      homepage = "https://github.com/flatpak/libportal";
>      license = lib.licenses.lgpl3Plus;
>      maintainers = with lib.maintainers; [ jtojnar ];
> -    platforms = lib.platforms.unix;
> +    # libportal needs memfd_create which is available on some unixes but not darwin
> +    platforms = lib.subtractLists lib.platforms.darwin lib.platforms.unix;

`lib.platforms.linux ++ lib.platforms.freebsd;` might be more appropriate, unsure
