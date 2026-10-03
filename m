From: "AlexAntonik" <AlexAntonik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fcitx5-ori: init at 0.1
Date: Sat, 03 Oct 2026 17:16:22 +0000
Message-ID: <569644.rc4174090759@nixpkgs.nixlore.dev>
In-Reply-To: <569644.patch.3018633ed665@nixpkgs.nixlore.dev>
References: <569644@nixpkgs.nixlore.dev> <569644.patch.3018633ed665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569644#discussion_r4174090759
X-GitHub-Login: AlexAntonik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fc/fcitx5-ori/package.nix b/pkgs/by-name/fc/fcitx5-ori/package.nix
> @@ -0,0 +1,41 @@
> [...]
> +    runHook preInstall
> +
> +    mkdir -p $out/share/fcitx5/themes
> +    cp -r OriDark OriLight $out/share/fcitx5/themes
> +    jdupes --quiet --link-soft --recurse $out/share
> +
> +    runHook postInstall
> +  '';

Is `jdupes` actually needed here? Looks like there are no duplicates, so
it may be doing nothing.
