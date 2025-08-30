From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Full: obsolete and remove
Date: Sat, 30 Aug 2025 21:26:37 +0000
Message-ID: <433833.rc2312114590@nixpkgs.nixlore.dev>
In-Reply-To: <433833.patch.fb9155a57662@nixpkgs.nixlore.dev>
References: <433833@nixpkgs.nixlore.dev> <433833.patch.fb9155a57662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433833#discussion_r2312114590
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bl/bluez/package.nix b/pkgs/by-name/bl/bluez/package.nix
> @@ -186,18 +182,7 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> -    changelog = "https://git.kernel.org/pub/scm/bluetooth/bluez.git/tree/ChangeLog?h=${finalAttrs.version}";
> -    license = with lib.licenses; [
> -      bsd2
> -      gpl2Plus
> -      lgpl21Plus
> -      mit
> -    ];
> +  meta = bluez-headers.meta // {

This breaks `meta.position`.
