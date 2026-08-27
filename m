From: "pancaek" <pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] retroshare: fix desktop entry
Date: Thu, 27 Aug 2026 07:33:05 +0000
Message-ID: <556929.rc3869645749@nixpkgs.nixlore.dev>
In-Reply-To: <556929.patch.2ccccbb040eb@nixpkgs.nixlore.dev>
References: <556929@nixpkgs.nixlore.dev> <556929.patch.2ccccbb040eb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556929#discussion_r3869645749
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/retroshare/package.nix b/pkgs/by-name/re/retroshare/package.nix
> @@ -107,6 +107,10 @@ stdenv.mkDerivation rec {
>    postInstall = ''
>      # BT DHT bootstrap
>      cp libbitdht/src/bitdht/bdboot.txt $out/share/retroshare
> +
> +    substituteInPlace $out/share/applications/retroshare.desktop \
> +      --replace-fail "/usr/bin/retroshare" "$out/bin/retroshare" \
> +      --replace-fail "/usr/share/pixmaps/retroshare.xpm" "$out/share/pixmaps/retroshare.xpm"

```suggestion
      --replace-fail "/usr/bin/retroshare" "$out/bin/retroshare" \
      --replace-fail "/usr/share/pixmaps/retroshare.xpm" "retroshare"
```
