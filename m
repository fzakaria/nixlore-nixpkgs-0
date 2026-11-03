From: "jansol" <jansol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tauon: install AppStream metainfo file
Date: Tue, 03 Nov 2026 22:25:54 +0000
Message-ID: <577138.rc4461186724@nixpkgs.nixlore.dev>
In-Reply-To: <577138.patch.6cc121d056ff@nixpkgs.nixlore.dev>
References: <577138@nixpkgs.nixlore.dev> <577138.patch.6cc121d056ff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577138#discussion_r4461186724
X-GitHub-Login: jansol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ta/tauon/package.nix b/pkgs/by-name/ta/tauon/package.nix
> @@ -171,6 +171,8 @@ python3Packages.buildPythonApplication {
>      mv $out/bin/tauonmb $out/bin/tauon
>      mkdir -p $out/share/applications
>      install -Dm755 extra/tauonmb.desktop $out/share/applications/tauonmb.desktop
> +    mkdir -p $out/share/metainfo
> +    install -Dm644 extra/com.github.taiko2k.tauonmb.metainfo.xml -t $out/share/metainfo

If my reading of https://www.freedesktop.org/software/appstream/docs/chap-Metadata.html#tag-launchable is correct, we need to patch the xml file to have the actual name of the .desktop file in the launchable tag?
