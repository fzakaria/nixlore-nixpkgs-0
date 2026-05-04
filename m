From: "blemouzy" <blemouzy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bcompare: 4.4.7.28397 -> 5.2.0.31950
Date: Mon, 04 May 2026 09:15:45 +0000
Message-ID: <435513.rc3180499345@nixpkgs.nixlore.dev>
In-Reply-To: <435513.rc3179489194@nixpkgs.nixlore.dev>
References: <435513@nixpkgs.nixlore.dev> <435513.rc3179489194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435513#discussion_r3180499345
X-GitHub-Login: blemouzy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bc/bcompare/package.nix b/pkgs/by-name/bc/bcompare/package.nix
> @@ -0,0 +1,117 @@
> [...]
> +    '';
> +
> +    installPhase = ''
> +      mkdir -p $out/{bin,lib,share}
> +
> +      cp -R usr/{bin,lib,share} $out/
> +
> +      # Remove library that refuses to be autoPatchelf'ed

`bcompare_ext_kde*.amd64.so` seems to be the extension used to add Beyond Compare to Dolphin (source: https://forum.scootersoftware.com/forum/beyond-compare-discussion/general-aa/97408-linux-qt-6-instead-of-already-eol-qt-5?p=97475#post97475).

- `bcompare_ext_kde.amd64.so` is linked with Qt4
- `bcompare_ext_kde5.amd64.so` is linked with Qt5
- `bcompare_ext_kde6.amd64.so` is linked to Qt6

As nixpkgs provides Qt6 KDE environment, removing extension for Qt4 and Qt5 is probably safe.
