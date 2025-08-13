From: "noisesfromspace" <noisesfromspace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: plex
Date: Wed, 13 Aug 2025 16:03:00 +0000
Message-ID: <433054.c3184515018@nixpkgs.nixlore.dev>
In-Reply-To: <433054@nixpkgs.nixlore.dev>
References: <433054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/433054#issuecomment-3184515018
X-GitHub-Login: noisesfromspace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see I'm not the only one. If you want to update to the newer version using overlays this works for me: 

```
    customplex = prev.plex.override {
      plexRaw = prev.plexRaw.overrideAttrs (old: rec {
        pname = "plexmediaserver";
        version = "1.42.1.10060-4e8b05daf";
        src = prev.fetchurl {
          url = "https://downloads.plex.tv/plex-media-server-new/${version}/debian/plexmediaserver_${version}_amd64.deb";
          sha256 = "sha256:1x4ph6m519y0xj2x153b4svqqsnrvhq9n2cxjl50b9h8dny2v0is";
        };
        passthru = old.passthru // {
          inherit version;
        };
      });
    };
```
And then setting `services.plex.package = pkgs.customplex`. Can also be done inline if you replace prev with pkgs.
