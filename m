From: "MaxWipfli" <MaxWipfli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] icestorm: 2020.12.04 -> 0-unstable-2025-06-03
Date: Tue, 05 Aug 2025 14:01:51 +0000
Message-ID: <430846.c3155369605@nixpkgs.nixlore.dev>
In-Reply-To: <430846@nixpkgs.nixlore.dev>
References: <430846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430846#issuecomment-3155369605
X-GitHub-Login: MaxWipfli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apparently `arachne-pnr` and `nextpnrWithGui` do not build on Darwin (`sandbox = true`):

```
building '/nix/store/257qkc9pdjd6prxlsajid34bvbhmkfvb-arachne-pnr-2019.07.29.drv'...
error: derivation '/nix/store/002za9d28a2d675lhg7sgsxf6a7a7i6i-nextpnr-0.8.drv' specifies a sandbox profile, but this is only allowed when 'sandbox' is 'relaxed'
5 packages failed to build:
arachne-pnr glasgow glasgow.dist nextpnr nextpnrWithGui
```

The issue is that Qt5 is not available in the sandbox:
https://github.com/NixOS/nixpkgs/blob/3fc72d286c51962d0a0deffc29d23bcd9fe30bed/pkgs/development/libraries/qt-5/modules/qtbase.nix#L187-L190

I assume this cannot/should not be fixed within this PR, correct? Thank you for your patience with a first-time contributor, @acid-bong. :smile:
