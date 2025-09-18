From: "sund3RRR" <sund3RRR@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: amnezia-vpn: cant connect to amneziawg protocol
Date: Thu, 18 Sep 2025 21:31:48 +0000
Message-ID: <444094.c3309787115@nixpkgs.nixlore.dev>
In-Reply-To: <444094@nixpkgs.nixlore.dev>
References: <444094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/444094#issuecomment-3309787115
X-GitHub-Login: sund3RRR
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can use this overlay to override version in your configuration.nix
But you'll need to build it from source :)

```nix
  nixpkgs.overlays = [
    (final: prev: {
      amneziawg-go = prev.amneziawg-go.overrideAttrs (
        finalAttrs: prevAttrs: {
          name = "amneziawg-go";
          version = "0.2.13";

          src = prev.fetchFromGitHub {
            owner = "amnezia-vpn";
            repo = "amneziawg-go";
            tag = "v${finalAttrs.version}";
            hash = "sha256-vXSPUGBMP37kXJ4Zn5TDLAzG8N+yO/IIj9nSKrZ+sFA=";
          };

          vendorHash = "sha256-9OtIb3UQXpAA0OzPhDIdb9lXZQHHiYCcmjHAU+vCtpk=";
        }
      );
    })
  ];
```
