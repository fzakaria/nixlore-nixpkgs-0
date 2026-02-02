From: "neobrain" <neobrain@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] processing: Move to gradle-based build
Date: Mon, 02 Feb 2026 15:33:40 +0000
Message-ID: <466611.rc2754943765@nixpkgs.nixlore.dev>
In-Reply-To: <466611.rc2754791250@nixpkgs.nixlore.dev>
References: <466611@nixpkgs.nixlore.dev> <466611.rc2754791250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466611#discussion_r2754943765
X-GitHub-Login: neobrain
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/processing/package.nix b/pkgs/by-name/pr/processing/package.nix
> @@ -107,38 +137,36 @@ stdenv.mkDerivation rec {
> [...]
> +    gradle createDistributable
> +
> +    mkdir -p $out/lib
> +    cp -dpr app/build/compose/binaries/main/app/Processing/lib/* $out/lib/
> +    cp -dpr app/build/compose/binaries/main/app/Processing/bin $out/unwrapped
> +
>      mkdir -p $out/share/applications/
>      cp -dp build/linux/${pname}.desktop $out/share/applications/

Where does the deb come from? Does gradle generate it automatically for you?

Nix can write its own desktop file if need be, though it still needs to know where to find official icons etc.
