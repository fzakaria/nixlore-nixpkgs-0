From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nginx: return nginx config formatter
Date: Tue, 26 May 2026 16:12:13 +0000
Message-ID: <510330.rc3305200531@nixpkgs.nixlore.dev>
In-Reply-To: <510330.patch.a5b9d2cc50fd@nixpkgs.nixlore.dev>
References: <510330@nixpkgs.nixlore.dev> <510330.patch.a5b9d2cc50fd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510330#discussion_r3305200531
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/writers/scripts.nix b/pkgs/build-support/writers/scripts.nix
> @@ -1111,8 +1103,9 @@ rec {
>          nativeBuildInputs = [ gixy ];
>        } # sh
>        ''
> -        # nginx-config-formatter has an error - https://github.com/1connect/nginx-config-formatter/issues/16
> -        awk -f ${awkFormatNginx} "$textPath" | sed '/^\s*$/d' > $out
> +        cp "$textPath" $out
> +        ${pkgs.nginx-config-formatter}/bin/nginxfmt --max-empty-lines 0 $out
> +        ${pkgs.gnused}/bin/sed -i 's/ ;/;/g' $out

lib.getExe
