From: "Skyb0rg007" <Skyb0rg007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/account-utils: Error message displayed on login
Date: Wed, 19 Aug 2026 19:55:48 +0000
Message-ID: <554085.c5347270337@nixpkgs.nixlore.dev>
In-Reply-To: <554085@nixpkgs.nixlore.dev>
References: <554085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/554085#issuecomment-5347270337
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After a lot of testing, it's triggered by GNOME Keyring's PAM module:

```nix
{
  services.homed.enable = true;
  services.nscd.enable = true;
  security.account-utils.enable = true;
  security.pam.services.login.enableGnomeKeyring = true;
  nix.settings.experimental-features = [ "auto-allocate-uids" ];
  nix.settings.auto-allocate-uids = true;
  system.stateVersion = "26.11";
}
```
