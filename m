From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: replace "yes" else "no" usages to lib.boolToYesNo
Date: Mon, 13 Oct 2025 17:50:35 +0000
Message-ID: <442387.rc2426976020@nixpkgs.nixlore.dev>
In-Reply-To: <442387.r3332539835@nixpkgs.nixlore.dev>
References: <442387@nixpkgs.nixlore.dev> <442387.r3332539835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442387#discussion_r2426976020
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/vsftpd.nix b/nixos/modules/services/networking/vsftpd.nix
> @@ -26,7 +26,7 @@ let
>    inherit (pkgs) vsftpd;
>  
>    yesNoOption = nixosName: vsftpdName: default: description: {
> -    cfgText = "${vsftpdName}=${if getAttr nixosName cfg then "YES" else "NO"}";
> +    cfgText = "${vsftpdName}=${toUpper (boolToYesNo (getAttr nixosName cfg))}";

Not sure whether that was left-over or not.
