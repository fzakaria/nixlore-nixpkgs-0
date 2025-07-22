From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] phira{,-unwrapped,-free}: init at 0.6.7
Date: Tue, 22 Jul 2025 12:56:15 +0000
Message-ID: <426525.rc2222449353@nixpkgs.nixlore.dev>
In-Reply-To: <426525.patch.9d4bbcda3a04@nixpkgs.nixlore.dev>
References: <426525@nixpkgs.nixlore.dev> <426525.patch.9d4bbcda3a04@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426525#discussion_r2222449353
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ph/phira/package.nix b/pkgs/by-name/ph/phira/package.nix
> @@ -0,0 +1,104 @@
> [...]
> +      phira_root=$out/share/phira
> +      mkdir -p $phira_root
> +      unzip ${bin-src} "assets/*" -d $phira_root
> +
> +      makeWrapper $out/bin/phira-main $out/bin/phira \
> +        ${lib.optionalString stdenv.hostPlatform.isLinux "--suffix LD_LIBRARY_PATH : ${lib.makeLibraryPath [ libGL ]}"} \
> +        --run '
> +          export PHIRA_ROOT=''${PHIRA_ROOT-"$HOME/.local/share/phira"}

Don't think putting the logic here is a good one. And without it we can make use of `makeBinaryWrapper` which should be faster.
