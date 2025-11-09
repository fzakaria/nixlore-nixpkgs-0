From: "zierf" <zierf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: obs-studio: Browser source codecs missing
Date: Sun, 09 Nov 2025 13:11:53 +0000
Message-ID: <429162.c3508297720@nixpkgs.nixlore.dev>
In-Reply-To: <429162@nixpkgs.nixlore.dev>
References: <429162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/429162#issuecomment-3508297720
X-GitHub-Login: zierf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have since found out that CEF apparently has to be compiled with proprietary codecs intentionally.
- [Build CEF with proprietary codecs support in OSX Sierra](https://stackoverflow.com/a/48651753)
- [Can Chromium Embedded Framework's MediaRecorder support h.264 MIME types?](https://stackoverflow.com/a/65894008)

Something along those lines, activating GN flags and then using them to enable the compilation of the codecs.
```SH
export CEF_USE_GN=1
export GN_DEFINES="is_official_build=true proprietary_codecs=1 ffmpeg_branding=Chrome"
```

I'm not sure exactly how to check the build flags of the `cef-binary` package that was used, or what the best way to replace it would be. Perhaps it could be provided as optional input while `allowUnfree` is enabled.

It would be really great to be able to use one of the most widely used codecs, especially since `ffmpeg` could provide it and current graphics cards also have the appropriate hardware support.
