From: "twicefoldampersands" <twicefoldampersands@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qss-m: init at 1.6.5
Date: Sun, 08 Mar 2026 20:48:34 +0000
Message-ID: <497090.rc2902401979@nixpkgs.nixlore.dev>
In-Reply-To: <497090.rc2901693327@nixpkgs.nixlore.dev>
References: <497090@nixpkgs.nixlore.dev> <497090.rc2901693327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497090#discussion_r2902401979
X-GitHub-Login: twicefoldampersands
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/qs/qss-m/package.nix b/pkgs/by-name/qs/qss-m/package.nix
> @@ -0,0 +1,123 @@
> [...]
> +  preInstall = ''
> +    mkdir -p "$out/bin"
> +    substituteInPlace Makefile --replace "/usr/local/games/quake" "$out/bin/qss-m"
> +  '';
> +
> +  enableParallelBuilding = true;
> +
> +  installPhase = ''

This works quite nicely as a change, and I agree with the rationale, ensuring the package installation and icon installation are in different phases: will be merging this as a commit.
