From: "qweered" <qweered@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] alice-tools: move to by-name, modernize
Date: Tue, 24 Feb 2026 18:06:45 +0000
Message-ID: <474910.rc2848773059@nixpkgs.nixlore.dev>
In-Reply-To: <474910.rc2655529078@nixpkgs.nixlore.dev>
References: <474910@nixpkgs.nixlore.dev> <474910.rc2655529078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474910#discussion_r2848773059
X-GitHub-Login: qweered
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

Reverted
