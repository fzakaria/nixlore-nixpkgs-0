From: "Mistyttm" <Mistyttm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/orca: Screen reader on by default on non-GNOME desktops, cannot be disabled
Date: Tue, 18 Nov 2025 22:43:05 +0000
Message-ID: <462935.c3549735837@nixpkgs.nixlore.dev>
In-Reply-To: <462935@nixpkgs.nixlore.dev>
References: <462935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/462935#issuecomment-3549735837
X-GitHub-Login: Mistyttm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had assumed this was kalk like my issue, but I think my actual fix was explicitly declaring all these options as false:

```nix
services.xserver.desktopManager.gnome.enable = false;
services.gnome.core-os-services.enable = false;
systemd.user.services.orca.enable = false;
services.gnome.at-spi2-core.enable = false;
```

Why the have to be explicitly declared false is beyond me
