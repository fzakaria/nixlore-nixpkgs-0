From: "pinage404" <pinage404@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] speechd: refactor and small improvements
Date: Tue, 16 Dec 2025 00:42:02 +0000
Message-ID: <470797.rc2621297812@nixpkgs.nixlore.dev>
In-Reply-To: <470797.rc2617622714@nixpkgs.nixlore.dev>
References: <470797@nixpkgs.nixlore.dev> <470797.rc2617622714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470797#discussion_r2621297812
X-GitHub-Login: pinage404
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

I suspected that nix-init has been fooled by this file https://github.com/brailcom/speechd/blob/fbdb6b0bf25e1ec105d5d76e8fcd8a118e97c582/COPYING.GPL-3

I rollback to the original
