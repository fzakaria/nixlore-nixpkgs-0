From: "NickHu" <NickHu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kanata-tray: init at 0.7.1
Date: Mon, 24 Nov 2025 12:37:20 +0000
Message-ID: <458994.rc2556135651@nixpkgs.nixlore.dev>
In-Reply-To: <458994.patch.708ffb66ab85@nixpkgs.nixlore.dev>
References: <458994@nixpkgs.nixlore.dev> <458994.patch.708ffb66ab85@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458994#discussion_r2556135651
X-GitHub-Login: NickHu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ka/kanata-tray/package.nix b/pkgs/by-name/ka/kanata-tray/package.nix
> @@ -0,0 +1,59 @@
> [...]
> +  ++ lib.optionals stdenv.isLinux [
> +    libayatana-appindicator
> +    gtk3
> +  ];
> +
> +  postInstall = ''
> +    wrapProgram $out/bin/kanata-tray \
> +    --run 'export KANATA_TRAY_LOG_DIR=''${KANATA_TRAY_LOG_DIR-$HOME/.cache}' \

This should probably be respect `$XDG_CACHE_HOME` (note: typically unset on macos)
