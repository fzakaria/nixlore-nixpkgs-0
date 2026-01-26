From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/32] various: move to pkgs/by-name
Date: Mon, 26 Jan 2026 14:10:18 +0000
Message-ID: <483842.rc2727758266@nixpkgs.nixlore.dev>
In-Reply-To: <483842.patch.3c439f727510@nixpkgs.nixlore.dev>
References: <483842@nixpkgs.nixlore.dev> <483842.patch.3c439f727510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483842#discussion_r2727758266
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vi/virtualgl/package.nix b/pkgs/by-name/vi/virtualgl/package.nix
> @@ -2,7 +2,9 @@
>    stdenv,
>    lib,
>    virtualglLib,
> -  virtualglLib_i686 ? null,
> +  pkgsi686Linux,
> +  virtualglLib_i686 ?
> +    if stdenv.hostPlatform.system == "x86_64-linux" then pkgsi686Linux.virtualglLib else null,

That condition should be inline, as packages should no be overwritten to null.
