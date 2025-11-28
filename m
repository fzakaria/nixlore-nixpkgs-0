From: "m4r1vs" <m4r1vs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] eb-garamond: disable ttfautohint's GUI
Date: Fri, 28 Nov 2025 15:12:46 +0000
Message-ID: <463023.c3589673847@nixpkgs.nixlore.dev>
In-Reply-To: <463023@nixpkgs.nixlore.dev>
References: <463023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463023#issuecomment-3589673847
X-GitHub-Login: m4r1vs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixed the darwin build failure with this overlay for now:
```
eb-garamond = prev.eb-garamond.overrideAttrs {
  nativeBuildInputs = with prev; [
    fontforge
    python3
    ttfautohint-nox
  ];
};
```
