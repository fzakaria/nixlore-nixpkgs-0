From: "trazfr" <trazfr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spotify/darwin: 1.2.64.408 -> 1.2.69.449
Date: Fri, 15 Aug 2025 21:33:37 +0000
Message-ID: <433211.rc2279925852@nixpkgs.nixlore.dev>
In-Reply-To: <433211.rc2279658041@nixpkgs.nixlore.dev>
References: <433211@nixpkgs.nixlore.dev> <433211.rc2279658041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433211#discussion_r2279925852
X-GitHub-Login: trazfr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sp/spotify/darwin.nix b/pkgs/by-name/sp/spotify/darwin.nix
> @@ -11,18 +11,18 @@
> [...]
> +        hash = "sha256-x9lpcQI1kZc4OIvQBhKXmI7t/2DIDbzufZhpNCKTxPA=";
>        })
>      else
>        (fetchurl {
> -        url = "https://web.archive.org/web/20250522130546/https://download.scdn.co/Spotify.dmg";
> -        hash = "sha256-P8itkT2w7xQl0WfMLcNHgi1zcoYMqOdGmNDXdwhZBUs=";
> +        url = "https://web.archive.org/web/20250811170211/https://download.scdn.co/Spotify.dmg";
> +        hash = "sha256-ZdA+d0bFykDIv1w8zl2k7MWvWGpJhXBLyTno8miUuLw=";

👋 Hello,

Indeed... what have I done?

```bash
$ NIXPKGS_ALLOW_UNFREE=1 nix-build -A spotify --check
building '/nix/store/sgwcf2mlz70hjs9h15xgkf7zk1wmzs65-Spotify.dmg.drv'...

trying https://web.archive.org/web/20250811170211/https://download.scdn.co/Spotify.dmg
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
100  141M  100  141M    0     0   896k      0  0:02:41  0:02:41 --:--:--  594k
error: hash mismatch in fixed-output derivation '/nix/store/sgwcf2mlz70hjs9h15xgkf7zk1wmzs65-Spotify.dmg.drv':
         specified: sha256-ZdA+d0bFykDIv1w8zl2k7MWvWGpJhXBLyTno8miUuLw=
            got:    sha256-z6pmQ3Wmwnd3YQNf1WPdPNCRxHX1PjqAEt50trGe0Bk=
error: 1 dependencies of derivation '/nix/store/1lm609892x6fij4bhxgw01nzyckq7abz-spotify-1.2.69.449.drv' failed to build
```

Thanks for checking!
I'll double-check aarch64 before updating the PR
