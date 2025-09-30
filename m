From: "Allsimon" <Allsimon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] epson-tm-t88vi: init at 3.0.0.0
Date: Tue, 30 Sep 2025 16:44:20 +0000
Message-ID: <446904.rc2392234389@nixpkgs.nixlore.dev>
In-Reply-To: <446904.rc2386497041@nixpkgs.nixlore.dev>
References: <446904@nixpkgs.nixlore.dev> <446904.rc2386497041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446904#discussion_r2392234389
X-GitHub-Login: Allsimon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ep/epson-tm-t88vi/package.nix b/pkgs/by-name/ep/epson-tm-t88vi/package.nix
> @@ -0,0 +1,37 @@
> [...]
> +  buildInputs = [ cups ];
> +  nativeBuildInputs = [ cmake ];
> +
> +  unpackPhase = ''
> +    tar -zxf $src/tmx-cups-src-ThermalReceipt-${version}.tar.gz --strip-components=1 -C .
> +
> +    substituteInPlace ./ppd/*.ppd --replace "rastertotmtr" "$out/lib/cups/filter/rastertotmtr"
> +    install -d $out/share/cups/model/EPSON

oh my bad, I didn't noticed that `$PWD` change between the phases. unpackPhase and postPatch are in `/build`, installPhase is in `/build/build`

thanks a lot for your review, the code is much cleaner and I learned a lot
