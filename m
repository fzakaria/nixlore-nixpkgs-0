From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tcpreplay: Fix build after splitting libpcap to multiple outputs
Date: Thu, 11 Sep 2025 18:12:21 +0000
Message-ID: <442048.rc2341968541@nixpkgs.nixlore.dev>
In-Reply-To: <442048.patch.d0a565c182d4@nixpkgs.nixlore.dev>
References: <442048@nixpkgs.nixlore.dev> <442048.patch.d0a565c182d4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442048#discussion_r2341968541
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tc/tcpreplay/package.nix b/pkgs/by-name/tc/tcpreplay/package.nix
> @@ -17,6 +17,13 @@ stdenv.mkDerivation rec {
> [...]
>    buildInputs = [ libpcap ];
>  
> +  # Allow having different prefix for header files (default output
> +  # "out") and libraries ("lib" output)
> +  postPatch = ''
> +    substituteInPlace configure \
> +      --replace-fail 'ls ''${testdir}/$dir/libpcap' 'ls ${lib.getLib libpcap}/$dir/libpcap'
> +  '';

While this works, my preferred fix would be to patch out [this monstrosity](https://github.com/appneta/tcpreplay/blob/master/configure.ac#L693-L860) with something correct for building with Nix, where we understand exaction where libpcap is and where its headers are.
