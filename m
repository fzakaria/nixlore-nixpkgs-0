From: "WheelsForReals" <WheelsForReals@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: parallel-launcher
Date: Wed, 04 Mar 2026 23:13:04 +0000
Message-ID: <496624.c4000893884@nixpkgs.nixlore.dev>
In-Reply-To: <496624@nixpkgs.nixlore.dev>
References: <496624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/496624#issuecomment-4000893884
X-GitHub-Login: WheelsForReals
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This was caused by #472656 and will be fixed by #493988, but that won't land on master or nixos-unstable until after the next staging cycle.

I was just going to wait for that fix to land rather than introduce a temporary workaround. This is that temporary workaround I have been using locally in the meantime:
```nix
(pkgs.parallel-launcher.overrideAttrs (oldAttrs: {
  preConfigure = ''
    QMAKE="${pkgs.qt6.qtbase}/bin/qmake"
  ''
  + oldAttrs.preConfigure;
}))
```
