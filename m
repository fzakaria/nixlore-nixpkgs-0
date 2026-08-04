From: "nick-linux8" <nick-linux8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] shotcut: fix build on darwin
Date: Tue, 04 Aug 2026 14:43:06 +0000
Message-ID: <548583.c5180633441@nixpkgs.nixlore.dev>
In-Reply-To: <548583@nixpkgs.nixlore.dev>
References: <548583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548583#issuecomment-5180633441
X-GitHub-Login: nick-linux8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd rather not rely on passthru to keep this in sync, inline override guarantees the dedup at the point where MLT actually declares its own deps. So yes this style
```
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

Is the one I deem the better way for something like MLT which is a framework meant to expose many things to many packages. Then Shotcut should use the identical inline override for its own frei0r/FREI0R_PATH wrapping, since the override is pure, it'll resolve to the same store path MLT built against, no passthru needed to guarantee that. To me this offers less opportunity to conflict(or silently drop) across the MLT tree.
