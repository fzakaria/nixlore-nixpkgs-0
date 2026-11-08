From: "barsikus007" <barsikus007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bcompare: 5.2.4.32425 -> 5.2.7.32913, fix wayland and timezone crash
Date: Sun, 08 Nov 2026 09:37:00 +0000
Message-ID: <580901.rc4505743970@nixpkgs.nixlore.dev>
In-Reply-To: <580901.rc4504260614@nixpkgs.nixlore.dev>
References: <580901@nixpkgs.nixlore.dev> <580901.rc4504260614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580901#discussion_r4505743970
X-GitHub-Login: barsikus007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bc/bcompare/package.nix b/pkgs/by-name/bc/bcompare/package.nix
> @@ -67,12 +67,18 @@ let
> [...]
>  
>          substituteInPlace $out/lib/beyondcompare/bcmount.sh \
>            --replace-fail "python3" "${python.interpreter}"
>        '';
>  
> +      postFixup = ''
> +        # redirect /usr/share/zoneinfo to /etc/zoneinfo (exact 19 bytes) to fix profiles hang
> +        sed --in-place "s|/usr/share/zoneinfo|/etc/./././zoneinfo|g" $out/lib/beyondcompare/BCompare

`$out/lib/beyondcompare/BCompare` is a compiled ELF binary, not a text file (`substituteInPlace` fails on null bytes)
