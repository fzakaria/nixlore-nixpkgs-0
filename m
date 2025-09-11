From: "wentasah" <wentasah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tcpreplay: Fix build after splitting libpcap to multiple outputs
Date: Thu, 11 Sep 2025 17:57:00 +0000
Message-ID: <442048.rc2341934635@nixpkgs.nixlore.dev>
In-Reply-To: <442048.rc2341905876@nixpkgs.nixlore.dev>
References: <442048@nixpkgs.nixlore.dev> <442048.rc2341905876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442048#discussion_r2341934635
X-GitHub-Login: wentasah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tc/tcpreplay/package.nix b/pkgs/by-name/tc/tcpreplay/package.nix
> @@ -17,6 +17,13 @@ stdenv.mkDerivation rec {
>  
>    buildInputs = [ libpcap ];
>  
> +  # Allow having different prefix for header files (libpcap) and
> +  # libraries (libpcap.lib)
> +  postPatch = ''
> +    substituteInPlace configure \
> +      --replace-fail 'ls ''${testdir}/$dir/libpcap' 'ls ${libpcap.lib}/$dir/libpcap'

Fixed. Thanks!
