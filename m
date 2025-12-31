From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] alice-tools: move to by-name, modernize
Date: Wed, 31 Dec 2025 15:08:58 +0000
Message-ID: <474910.rc2655529078@nixpkgs.nixlore.dev>
In-Reply-To: <474910.patch.8269f796304b@nixpkgs.nixlore.dev>
References: <474910@nixpkgs.nixlore.dev> <474910.patch.8269f796304b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474910#discussion_r2655529078
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/al/alice-tools/package.nix b/pkgs/by-name/al/alice-tools/package.nix
> @@ -14,35 +14,41 @@
> [...]
> +let
> +  qt = if withQt5 then qt5 else qt6;
> +  withGUI = withQt5 || withQt6;
> +in
>  
>  stdenv.mkDerivation (finalAttrs: {
> -  pname = "alice-tools" + lib.optionalString withGUI "-qt${lib.versions.major qtbase.version}";
> +  pname = "alice-tools";

Why?
