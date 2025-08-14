From: "mitchty" <mitchty@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: plex
Date: Thu, 14 Aug 2025 00:37:51 +0000
Message-ID: <433054.c3186281797@nixpkgs.nixlore.dev>
In-Reply-To: <433054@nixpkgs.nixlore.dev>
References: <433054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/433054#issuecomment-3186281797
X-GitHub-Login: mitchty
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did similar but just found a mirror of the specific version instead, this is my quick hack when I wasn't sure if it was my isp or cloudflare:

```nix
  plex = super.plex.overrideAttrs (_: rec {
    version = "1.41.9.9961-46083195d";
    src = super.fetchurl {
      url = "http://gentoo-mirror.flux.utah.edu/distfiles/41/plexmediaserver_${version}_amd64.deb";
      sha256 = "0hnwsh9x48xx9grgv4j30ymbr7v9bdfkl3dnfwjbqr0g3zb22av2";
    };
  });
```
