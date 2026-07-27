From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] poppler: fix mat2 build on Darwin by backporting upstream bugfix
Date: Mon, 27 Jul 2026 07:33:38 +0000
Message-ID: <546126.rc3655211121@nixpkgs.nixlore.dev>
In-Reply-To: <546126.rc3653856288@nixpkgs.nixlore.dev>
References: <546126@nixpkgs.nixlore.dev> <546126.rc3653856288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546126#discussion_r3655211121
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/poppler/default.nix b/pkgs/development/libraries/poppler/default.nix
> @@ -74,6 +79,19 @@ stdenv.mkDerivation (finalAttrs: {
>      hash = "sha256-TLTlo9yMte7HUciiPIuhn2H5be3AzQfSruawyOLPa6Q=";
>    };
>  
> +  patches = lib.optionals (lib.versionOlder finalAttrs.version "26.07.0") [

By the way [poppler-26.07.0](https://lists.freedesktop.org/archives/poppler/2026-July/015741.html), https://gitlab.freedesktop.org/poppler/poppler/-/compare/poppler-26.06.0...poppler-26.07.0
