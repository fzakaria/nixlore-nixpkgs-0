From: "Plamper" <Plamper@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/services.desktopManager.plasma6: Polkit rule for lockscreen fingerprint not correct
Date: Fri, 08 May 2026 09:14:42 +0000
Message-ID: <517804.c4405225366@nixpkgs.nixlore.dev>
In-Reply-To: <517804@nixpkgs.nixlore.dev>
References: <517804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/517804#issuecomment-4405225366
X-GitHub-Login: Plamper
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Additionally to the polkit rule, I have these options set:

```nix
  services.displayManager.plasma-login-manager.enable = true;
  services.desktopManager.plasma6.enable = true;

  # Force password on loginmanager
  # Fixes kde wallet unlock
  security.pam.services.login.fprintAuth = false;

  services.fprintd.enable = true;
  security.polkit.enable = true;
```
decactivating the pam service override doesn't fix it.
