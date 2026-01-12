From: "just1602" <just1602@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: fix `rec-set-dynamic-attrs`
Date: Mon, 12 Jan 2026 22:32:55 +0000
Message-ID: <479126.rc2684127952@nixpkgs.nixlore.dev>
In-Reply-To: <479126.patch.a7b37ea693a4@nixpkgs.nixlore.dev>
References: <479126@nixpkgs.nixlore.dev> <479126.patch.a7b37ea693a4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479126#discussion_r2684127952
X-GitHub-Login: just1602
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

@jtojnar I didn't play a lot ot with packaging, does it resolved your comment above?
