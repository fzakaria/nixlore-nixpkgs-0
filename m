From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] seniorpw: init at 0.8.1
Date: Mon, 15 Sep 2025 14:38:39 +0000
Message-ID: <442983.rc2349232267@nixpkgs.nixlore.dev>
In-Reply-To: <442983.patch.6b4d87c084f5@nixpkgs.nixlore.dev>
References: <442983@nixpkgs.nixlore.dev> <442983.patch.6b4d87c084f5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442983#discussion_r2349232267
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/se/seniorpw/package.nix b/pkgs/by-name/se/seniorpw/package.nix
> @@ -0,0 +1,77 @@
> [...]
> +  postPatch = ''
> +    substituteInPlace Makefile \
> +      --replace '--locked ' '--offline ' \
> +      --replace '$(PREFIX)/local/bin' '$(PREFIX)/bin' \
> +      --replace '$(PREFIX)/local/share' '$(PREFIX)/share'
> +  '';
> +
> +  buildPhase = ''

use rustPlatform.cargoSetupHook
