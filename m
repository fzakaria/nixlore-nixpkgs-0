From: "milahu" <milahu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: youtube-dl : youtube_dl.utils.RegexNotFoundError: Unable to extract Initial JS player n function name
Date: Tue, 10 May 2022 18:24:26 +0000
Message-ID: <169358.c1122726060@nixpkgs.nixlore.dev>
In-Reply-To: <169358@nixpkgs.nixlore.dev>
References: <169358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/169358#issuecomment-1122726060
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Use yt-dlp

nice. [yt-dlp](https://github.com/yt-dlp/yt-dlp#new-features) also has a self-update feature via `yt-dlp -U`
(which of course is bad for security, but who cares ...)

> youtube-dl : youtube_dl.utils.RegexNotFoundError

is fixed in master

```nix
{
  nixpkgs.overlays = [
    (pkgz: pkgs: {
      youtube-dl = pkgs.youtube-dl.overrideAttrs (old: {
        # fix: Unable to extract Initial JS player n function name
        patches = [];
        version = "unstable-2022-05-10"; # not used 0__o
        src = pkgz.fetchFromGitHub {
          owner = "ytdl-org";
          repo = "youtube-dl";
          rev = "c7965b9fc2cae54f244f31f5373cb81a40e822ab";
          sha256 = "sha256-PrXo8mNlNTD+Fjcb93LUsY5huAR9UCcvR/ujb3zT+1g=";
        };
        postInstall = ""; # fix: youtube-dl.zsh no such file
      });
    })
  ];
```
