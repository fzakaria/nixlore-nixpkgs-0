From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] posy-cursors-hyprcursor: init at 1.3
Date: Sun, 27 Jul 2025 14:46:58 +0000
Message-ID: <428842.rc2234016878@nixpkgs.nixlore.dev>
In-Reply-To: <428842.patch.37056151a93a@nixpkgs.nixlore.dev>
References: <428842@nixpkgs.nixlore.dev> <428842.patch.37056151a93a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428842#discussion_r2234016878
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/po/posy-cursors-hyprcursor/package.nix b/pkgs/by-name/po/posy-cursors-hyprcursor/package.nix
> @@ -0,0 +1,46 @@
> [...]
> +    mkdir -p $out/share/icons
> +    cp -r hyprcursor_themes/theme_* $out/share/icons
> +    cd $out/share/icons
> +    for dir in theme_*; do mv "$dir" "''${dir#theme_}"; done
> +    runHook postInstall
> +  '';
> +
> +  meta = with lib; {

remove with lib; as it increases eval times
