From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] speechd: refactor and small improvements
Date: Mon, 15 Dec 2025 00:13:12 +0000
Message-ID: <470797.rc2617622714@nixpkgs.nixlore.dev>
In-Reply-To: <470797.patch.e96fca22db96@nixpkgs.nixlore.dev>
References: <470797@nixpkgs.nixlore.dev> <470797.patch.e96fca22db96@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470797#discussion_r2617622714
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sp/speechd/package.nix b/pkgs/by-name/sp/speechd/package.nix
> @@ -143,9 +143,15 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>      homepage = "https://devel.freebsoft.org/speechd";
> -    license = lib.licenses.gpl2Plus;
> +    changelog = "https://github.com/brailcom/speechd/blob/${finalAttrs.src.rev}/NEWS";
> +    license = [
> +      lib.licenses.gpl2Only
> +      lib.licenses.gpl3Only
> +      lib.licenses.lgpl21Only
> +    ];

This does not look right. I see no GPL-3.0 licensed code and according to https://github.com/brailcom/speechd#licensing, the daemon is mainly `GPL-2.0-or-later` and the libraries `LGPL-2.1-or-later`. dotconf is dynamically linked so it should not have an effect on the license of the daemon, IIRC.
