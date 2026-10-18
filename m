From: "kurnevsky" <kurnevsky@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] okular: add mobile version
Date: Sun, 18 Oct 2026 11:28:16 +0000
Message-ID: <575303.rc4306840127@nixpkgs.nixlore.dev>
In-Reply-To: <575303.rc4306819295@nixpkgs.nixlore.dev>
References: <575303@nixpkgs.nixlore.dev> <575303.rc4306819295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575303#discussion_r4306840127
X-GitHub-Login: kurnevsky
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

cp -rs already creates symlinks. But it looks like everything works fine if the whole dir is a symlink, so changed it.
