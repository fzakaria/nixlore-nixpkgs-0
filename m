From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tcpreplay: Fix build after splitting libpcap to multiple outputs
Date: Thu, 11 Sep 2025 17:44:03 +0000
Message-ID: <442048.rc2341905876@nixpkgs.nixlore.dev>
In-Reply-To: <442048.patch.d0a565c182d4@nixpkgs.nixlore.dev>
References: <442048@nixpkgs.nixlore.dev> <442048.patch.d0a565c182d4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442048#discussion_r2341905876
X-GitHub-Login: pbsds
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

```suggestion
      --replace-fail 'ls ''${testdir}/$dir/libpcap' 'ls ${lib.getLib libpcap}/$dir/libpcap'
```
