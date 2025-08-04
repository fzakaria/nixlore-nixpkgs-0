From: "PedroHLC" <PedroHLC@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/display-managers: tty1 everywhere
Date: Mon, 04 Aug 2025 17:17:19 +0000
Message-ID: <428972.c3151688617@nixpkgs.nixlore.dev>
In-Reply-To: <428972@nixpkgs.nixlore.dev>
References: <428972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428972#issuecomment-3151688617
X-GitHub-Login: PedroHLC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You're right, `systemd.services.display-manager.enable` is evaluating to true.

Even if I set:

```
{
  services.displayManager.gdm.enable = false;
  services.displayManager.sddm.enable = false;
  services.xserver.displayManager.xpra.enable = false;
  services.xserver.displayManager.lightdm.enable = false;
  services.displayManager.ly.enable = false;
  services.displayManager.lemurs.enable = false;
}
```

It still evals to true, but it has to be some `mkDefault` since if I set it to `false`, it works without conflicts.
