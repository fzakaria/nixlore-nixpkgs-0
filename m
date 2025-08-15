From: "trazfr" <trazfr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spotify/darwin: 1.2.64.408 -> 1.2.69.449
Date: Fri, 15 Aug 2025 21:53:29 +0000
Message-ID: <433211.rc2279946384@nixpkgs.nixlore.dev>
In-Reply-To: <433211.rc2279658041@nixpkgs.nixlore.dev>
References: <433211@nixpkgs.nixlore.dev> <433211.rc2279658041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433211#discussion_r2279946384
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

aarch64 seems OK:

```bash
$ NIXPKGS_ALLOW_UNFREE=1 nix-build -A spotify --check
building '/nix/store/3w99ls51krqz961b4039h19zl5winnmi-SpotifyARM64.dmg.drv'...

trying https://web.archive.org/web/20250811170447/https://download.scdn.co/SpotifyARM64.dmg
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100  131M  100  131M    0     0  1067k      0  0:02:06  0:02:06 --:--:--  686k
checking outputs of '/nix/store/9dm9j5nrc8qfjn3w7lhiw6yr0v60hyap-spotify-1.2.69.449.drv'...
Running phase: unpackPhase
unpacking source archive /nix/store/443cfm9747ydzk86878vwxfkm1cygspg-SpotifyARM64.dmg
source root is .
Running phase: patchPhase
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
no configure script, doing nothing
Running phase: buildPhase
no Makefile or custom buildPhase, doing nothing
Running phase: installPhase
Running phase: fixupPhase
checking for references to /private/tmp/nix-build-spotify-1.2.69.449.drv-0/ in /nix/store/46af94ihjk81w594iw6nylngfi0c6ash-spotify-1.2.69.449...
patching script interpreter paths in /nix/store/46af94ihjk81w594iw6nylngfi0c6ash-spotify-1.2.69.449
stripping (with command strip and flags -S) in  /nix/store/46af94ihjk81w594iw6nylngfi0c6ash-spotify-1.2.69.449/Applications
/nix/store/68f7sr46kq5qpkl6qdac6lym40jlqw6l-spotify-1.2.69.449
```
