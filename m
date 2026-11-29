From: "UlyssesZh" <UlyssesZh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] subtitleedit: re-add at 5.2.0
Date: Sun, 29 Nov 2026 09:26:42 +0000
Message-ID: <568903.rc4730819439@nixpkgs.nixlore.dev>
In-Reply-To: <568903.patch.a86af52213fa@nixpkgs.nixlore.dev>
References: <568903@nixpkgs.nixlore.dev> <568903.patch.a86af52213fa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568903#discussion_r4730819439
X-GitHub-Login: UlyssesZh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/su/subtitleedit/package.nix b/pkgs/by-name/su/subtitleedit/package.nix
> @@ -0,0 +1,75 @@
> [...]
> +    substituteInPlace src/ui/Logic/VideoPlayers/LibVlcDynamic/LibVlcDynamicPlayer.cs \
> +      --replace-fail '"/usr/local/lib",' '"${libvlc}/lib",'
> +  '';
> +
> +  preFixup = ''
> +    install -Dm644 installer/flatpak/dk.nikse.subtitleedit.desktop $out/share/applications/dk.nikse.subtitleedit.desktop
> +    install -Dm644 installer/flatpak/dk.nikse.subtitleedit.metainfo.xml $out/share/metainfo/dk.nikse.subtitleedit.metainfo.xml
> +    install -Dm644 src/ui/Assets/SE.png $out/share/icons/hicolor/256x256/apps/dk.nikse.subtitleedit.png

There are a bunch of icons in `installer/flatpak/icons`. Should install all of them.
