From: "BatteredBunny" <BatteredBunny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] shotcut: fix build on darwin
Date: Tue, 04 Aug 2026 06:57:50 +0000
Message-ID: <548583.c5175640925@nixpkgs.nixlore.dev>
In-Reply-To: <548583@nixpkgs.nixlore.dev>
References: <548583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548583#issuecomment-5175640925
X-GitHub-Login: BatteredBunny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't quite understand why that would break other packages, its not like anything consumer facing has changed. It just gained a new passthru option which is optional to use. The mechanics of overriding the package deps is the same as before as well, which i think could be done better something like this:
```nix
{
  lib,
  fetchFromGitHub,
  stdenv,
  replaceVars,
  SDL2,
  opencv ? opencv4.override { ffmpeg-headless = ffmpeg; }
```

Are you suggesting to do it like this instead?
```nix
buildInputs = [
    gdk-pixbuf
    opencv4.override { ffmpeg-headless = ffmpeg; }
    ffmpeg
    fftw
    fontconfig
    frei0r.override { opencv = opencv4.override { ffmpeg-headless = ffmpeg; }; }
    
...
  preFixup = ''
    wrapProgram $out/bin/melt \
      --prefix FREI0R_PATH : ${frei0r.override { opencv = opencv4.override { ffmpeg-headless = ffmpeg; }; }}/lib/frei0r-1 \

```
