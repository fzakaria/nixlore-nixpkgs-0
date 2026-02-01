From: "jys1670" <jys1670@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] jetbrains.jdk: 21.0.9-1163.86 -> 25.0.2-b329.72
Date: Sun, 01 Feb 2026 08:58:32 +0000
Message-ID: <485812.c3830665587@nixpkgs.nixlore.dev>
In-Reply-To: <485812@nixpkgs.nixlore.dev>
References: <485812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485812#issuecomment-3830665587
X-GitHub-Login: jys1670
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have tested PyCharm (both x11 and wayland). All features, including the ones most prone to breaking (such as markdown or jupyter rendering), seem to work fine. Thanks!
```bash
# I hope this is correct way to test wayland
nix shell --impure --expr \
  'let flake = builtins.getFlake "github:Awakened-Redstone/nixpkgs/jetbrains-jdk-25"; 
   in (flake.legacyPackages.${builtins.currentSystem}.jetbrains.pycharm.override { forceWayland = true; })' \
  -c pycharm
```
