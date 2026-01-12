From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: fix `rec-set-dynamic-attrs`
Date: Mon, 12 Jan 2026 23:12:10 +0000
Message-ID: <479126.rc2684205848@nixpkgs.nixlore.dev>
In-Reply-To: <479126.rc2684127952@nixpkgs.nixlore.dev>
References: <479126@nixpkgs.nixlore.dev> <479126.rc2684127952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479126#discussion_r2684205848
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/sublime/4/common.nix b/pkgs/applications/editors/sublime/4/common.nix
> @@ -159,18 +157,20 @@ stdenv.mkDerivation rec {
> [...]
>        mkdir -p "$out/share/icons/hicolor/$size/apps"
> -      ln -s ''$${primaryBinary}/Icon/$size/* $out/share/icons/hicolor/$size/apps
> +      ln -s ${binaryPackage}/Icon/$size/* $out/share/icons/hicolor/$size/apps
>      done
>    '';
>  
>    passthru = {
> +    unwrapped = binaryPackage;

Thanks. Will also need to do the same for sublime-merge.
