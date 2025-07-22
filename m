From: "UlyssesZh" <UlyssesZh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] phira{,-unwrapped,-free}: init at 0.6.7
Date: Tue, 22 Jul 2025 19:20:40 +0000
Message-ID: <426525.rc2223627236@nixpkgs.nixlore.dev>
In-Reply-To: <426525.rc2222449353@nixpkgs.nixlore.dev>
References: <426525@nixpkgs.nixlore.dev> <426525.rc2222449353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426525#discussion_r2223627236
X-GitHub-Login: UlyssesZh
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

I don't want to maintain a patch with too much logic. The performance impact from `makeWrapper` is very minimal.
