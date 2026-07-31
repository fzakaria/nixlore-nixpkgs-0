From: "BlueskyFR" <BlueskyFR@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vivaldi: 26.05 8.1.4087.48 undefined symbol: av_dynamic_hdr_smpte2094_app5_to_t35
Date: Fri, 31 Jul 2026 01:39:01 +0000
Message-ID: <542284.c5138217580@nixpkgs.nixlore.dev>
In-Reply-To: <542284@nixpkgs.nixlore.dev>
References: <542284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/542284#issuecomment-5138217580
X-GitHub-Login: BlueskyFR
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FYI, pinning nixpkgs to `f36b4c3fca134c5b226efc1e7ed8259bc9feca6d` (#543292) fixes the issue for me, using:

```nix
# flake.nix
nixpkgs.url = "github:nixos/nixpkgs/f36b4c3fca134c5b226efc1e7ed8259bc9feca6d";
```

```nix
# Home Manager settings
pkgs.vivaldi.override {
  proprietaryCodecs = true;
  enableWidevine = true;
  vivaldi-ffmpeg-codecs = pkgs.vivaldi-ffmpeg-codecs;
  commandLineArgs = ["--ozone-platform-hint=auto"];
}
```
