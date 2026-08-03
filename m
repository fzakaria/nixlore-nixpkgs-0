From: "srd424" <srd424@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vivaldi: 26.05 8.1.4087.48 undefined symbol: av_dynamic_hdr_smpte2094_app5_to_t35
Date: Mon, 03 Aug 2026 20:14:29 +0000
Message-ID: <542284.c5171229907@nixpkgs.nixlore.dev>
In-Reply-To: <542284@nixpkgs.nixlore.dev>
References: <542284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/542284#issuecomment-5171229907
X-GitHub-Login: srd424
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can't make head or tail of what has been going on in the recent patches either in unstable or 26.05 :( To actually get a working browser in 26.05 I've ended up with:
```
  programs.vivaldi = {
    enable = true;
    package = (pkgs.vivaldi.override {
      proprietaryCodecs = true;
      vivaldi-ffmpeg-codecs = viv-codec-pkgs.vivaldi-ffmpeg-codecs.overrideAttrs (final: prev: {
        src = pkgs.fetchurl {
          url = "https://api.snapcraft.io/api/v1/snaps/download/XXzVIXswXKHqlUATPqGCj2w2l7BxosS8_117.snap";
          hash = "sha256-YEE7oF8NLGDCQ3gpY5z6B+7xDxcOumjOzwUztJUM+/s=";
        };
        version = "2026-05-18";
        installPhase = ''
          install -vD chromium-ffmpeg-git-${final.version}/chromium-ffmpeg/libffmpeg.so $out/lib/libffmpeg.so
        '';
      });
      enableWidevine = false;
    });
  };
```
