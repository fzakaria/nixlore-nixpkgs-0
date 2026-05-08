From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] amnezia-vpn: rework premium
Date: Fri, 08 May 2026 18:10:26 +0000
Message-ID: <518110.rc3210519015@nixpkgs.nixlore.dev>
In-Reply-To: <518110.patch.fc35ff6c8566@nixpkgs.nixlore.dev>
References: <518110@nixpkgs.nixlore.dev> <518110.patch.fc35ff6c8566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518110#discussion_r3210519015
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/am/amnezia-vpn/package.nix b/pkgs/by-name/am/amnezia-vpn/package.nix
> @@ -58,13 +58,19 @@ let
> [...]
> -    url = "https://raw.githubusercontent.com/amnezia-vpn/amnezia-client-lite/f45d6b242c1ac635208a72914e8df76ccb3aa44c/macos-signed-build.sh";
> -    hash = "sha256-PnaPVPlyglUphhknWwP7ziuwRz+WOz0k9WRw6Q0nG2c=";
> -    postFetch = ''
> -      sed -nri '/PROD_AGW_PUBLIC_KEY|PROD_S3_ENDPOINT/p' $out
> -    '';
> -  };
> +  dev-agw-public-key = lib.replaceStrings [ "\n" ] [ "\\n" ] (builtins.readFile ./dev_agw_public_key);
> +  dev-agw-endpoint = "http://gw.dev.amzsvc.com:80/";

please document why these magic files are here and where they are from or how they are generated.
