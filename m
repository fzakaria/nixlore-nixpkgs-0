From: "IncredibleLaser" <IncredibleLaser@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: ckb-next 0.6.2 [missing dbusmenu-qt5, breaking change in last 24h]
Date: Sat, 20 Sep 2025 14:52:10 +0000
Message-ID: <444209.c3315031496@nixpkgs.nixlore.dev>
In-Reply-To: <444209@nixpkgs.nixlore.dev>
References: <444209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/444209#issuecomment-3315031496
X-GitHub-Login: IncredibleLaser
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you don't need dbus-menu functionality (tbh I don't really know what it's useful for) you can use the following:

```
hardware.ckb-next = {
  enable = true;
  package = pkgs.ckb-next.overrideAttrs (old: {
    cmakeFlags = (old.cmakeFlags or [ ]) ++ [ "-DUSE_DBUS_MENU=0" ];
  });
};
```

This way, you don't need another nixpkgs input. I rebuilt with this and it seems to work fine under Plasma.
