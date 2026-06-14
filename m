From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] backintime-common: modernize
Date: Sun, 14 Jun 2026 22:34:56 +0000
Message-ID: <531716.rc3410366176@nixpkgs.nixlore.dev>
In-Reply-To: <531716.patch.0e99d67346ae@nixpkgs.nixlore.dev>
References: <531716@nixpkgs.nixlore.dev> <531716.patch.0e99d67346ae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531716#discussion_r3410366176
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ba/backintime-qt/package.nix b/pkgs/by-name/ba/backintime-qt/package.nix
> @@ -105,4 +104,6 @@ stdenv.mkDerivation {
>      wrapProgram "$out/bin/backintime-qt_polkit" \
>        --prefix PATH : "${lib.getBin polkit}/bin:$PATH"
>    '';
> +
> +  meta = lib.removeAttrs backintime-common.meta [ "outputsToInstall" ];

We should explicitly copy what we want as we otherwise also change meta.pos IIRC
