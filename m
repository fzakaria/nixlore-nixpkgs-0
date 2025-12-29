From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] alice-tools: move to by-name, modernize
Date: Mon, 29 Dec 2025 14:32:48 +0000
Message-ID: <474910.rc2651103538@nixpkgs.nixlore.dev>
In-Reply-To: <474910.r3616015308@nixpkgs.nixlore.dev>
References: <474910@nixpkgs.nixlore.dev> <474910.r3616015308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474910#discussion_r2651103538
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/al/alice-tools-gui/package.nix b/pkgs/by-name/al/alice-tools-gui/package.nix
> @@ -0,0 +1,57 @@
> [...]
> +  qt = if stdenv.hostPlatform.isDarwin then qt5 else qt6;
> +  inherit (alice-tools)
> +    src
> +    version
> +    meta
> +    nativeBuildInputs
> +    buildInputs
> +    ;

Do we *really* have to do it this way? This is essentially the same package, just a different variant of it. Duplicating it across multiple files seems silly.

Can't we keep it all in one file and have `override`s in `pkgs/top-level/all-packages.nix`?
