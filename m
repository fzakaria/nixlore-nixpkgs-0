From: "Suzu-lab" <Suzu-lab@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: floorp
Date: Tue, 09 Dec 2025 04:40:50 +0000
Message-ID: <465600.c3630279052@nixpkgs.nixlore.dev>
In-Reply-To: <465600@nixpkgs.nixlore.dev>
References: <465600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/465600#issuecomment-3630279052
X-GitHub-Login: Suzu-lab
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes. I solved it temporarily by creating an overlay.
It was a bit counterintuitive, since the package that needs to be overlayed is floorp-bin-unwrapped, and I was confused why I wasn't able to make it work with floorp or floorp-bin.

This is the code I used (probably good to go until they replace the build again later this week)
```
  nixpkgs.overlays = [
     (final: prev: {
    floorp-bin-unwrapped = prev.floorp-bin-unwrapped.overrideAttrs (old: {
      src = final.fetchurl {
        url = "https://github.com/Floorp-Projects/Floorp/releases/download/v12.7.0/floorp-linux-x86_64.tar.xz";
        hash = "sha256-feIRCZuyB8xwUoI1FMWJQ6yupgC2aAavADQ9mrk0zMM=";
      };
    });
  })
  ];
```
