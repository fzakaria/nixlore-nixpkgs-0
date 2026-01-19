From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/onlyoffice: allow using custom fonts
Date: Mon, 19 Jan 2026 12:12:34 +0000
Message-ID: <481367.rc2704515618@nixpkgs.nixlore.dev>
In-Reply-To: <481367.patch.f9576bd74df7@nixpkgs.nixlore.dev>
References: <481367@nixpkgs.nixlore.dev> <481367.patch.f9576bd74df7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481367#discussion_r2704515618
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/on/onlyoffice-documentserver/package.nix b/pkgs/by-name/on/onlyoffice-documentserver/package.nix
> @@ -76,6 +76,59 @@ let
> [...]
> +  # https://github.com/ONLYOFFICE/document-server-package/blob/master/common/documentserver/bin/documentserver-generate-allfonts.sh.m4
> +  x2t-with-fonts-and-themes = runCommand "x2t-with-fonts-and-themes" { } ''
> +    mkdir -p $out/web
> +    mkdir -p $out/converter
> +    mkdir -p $out/images
> +    mkdir -p $out/fonts
> +
> +    echo Generating fonts

(this is not new but moved from the `onlyoffice-documentserver-run-script` service startup to this derivation)
