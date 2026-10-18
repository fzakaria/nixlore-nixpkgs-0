From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] okular: add mobile version
Date: Sun, 18 Oct 2026 11:21:40 +0000
Message-ID: <575303.rc4306819295@nixpkgs.nixlore.dev>
In-Reply-To: <575303.patch.8404e15a2ed5@nixpkgs.nixlore.dev>
References: <575303@nixpkgs.nixlore.dev> <575303.patch.8404e15a2ed5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575303#discussion_r4306819295
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/kde/gear/okular/default.nix b/pkgs/kde/gear/okular/default.nix
> @@ -30,7 +40,24 @@ mkKdeDerivation {
> [...]
> +    moveToOutput bin/okularkirigami $mobile
> +    moveToOutput share/applications/org.kde.okular.kirigami.desktop $mobile
> +    moveToOutput 'share/applications/org.kde.mobile.okular_*.desktop' $mobile
> +    moveToOutput share/metainfo/org.kde.okular.kirigami.appdata.xml $mobile
> +
> +    # The desktop files of the mobile UI use the same icon, so make it
> +    # available when only the mobile output is installed.
> +    cp -rs $out/share/icons $mobile/share/

Could be a symlink then?
