From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] epson-tm-t88vi: init at 3.0.0.0
Date: Mon, 29 Sep 2025 22:48:29 +0000
Message-ID: <446904.rc2389431889@nixpkgs.nixlore.dev>
In-Reply-To: <446904.patch.ac07cc261b80@nixpkgs.nixlore.dev>
References: <446904@nixpkgs.nixlore.dev> <446904.patch.ac07cc261b80@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446904#discussion_r2389431889
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ep/epson-tm-t88vi/package.nix b/pkgs/by-name/ep/epson-tm-t88vi/package.nix
> @@ -0,0 +1,51 @@
> [...]
> +    install -d $out/share/cups/model/EPSON
> +    install $src/ppd/*.ppd $out/share/cups/model/EPSON
> +
> +    runHook postUnpack
> +  '';
> +
> +  postPatch = ''
> +    substituteInPlace ./ppd/*.ppd --replace "rastertotmtr" "$out/lib/cups/filter/rastertotmtr"

use replace-fail
