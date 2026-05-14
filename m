From: "TornaxO7" <TornaxO7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/crowdsec: journalctl datasources stop immediately when PrivateUsers=true hides the systemd-journal group
Date: Thu, 14 May 2026 10:45:39 +0000
Message-ID: <509038.c4449964144@nixpkgs.nixlore.dev>
In-Reply-To: <509038@nixpkgs.nixlore.dev>
References: <509038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/509038#issuecomment-4449964144
X-GitHub-Login: TornaxO7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I did some research, but It seemed quite involved tbh. I'm only a nix beginner..

Yeah, it's sadly not such an easy task and a bit cumbersome ._.

Here's a "short" version of what you'd need to do:

1. You need to copy the following files from my pull request:
  - `nixos/modules/services/security/crowdsec-firewall-bouncer.nix`
  - `nixos/modules/services/securiy/crowdsec.nix`
  - `pkgs/by-name/cr/crowdsec/package.nix`
2. You need to [replace](https://nixos.org/manual/nixos/stable/#sec-replace-modules) the current `crowdsec(-firewall-bouncer)` modules with the modules from my PR.
  So you need to do the following in your nix-config somewhere:
  ```nix
  {pkgs, ...}:
  let
    # assuming you copied the `package.nix` to `/tmp` from my first point above
    crowdsec-package = pkgs.callPackage /tmp/package.nix {};
  in
  {
    # disable the modules which are changed in my pr, so we can replace them
    disabledModules = [
      "services/security/crowdsec.nix"
      "services/security/crowdsec-firewall-bouncer.nix"
    ];

    # this re-adds the modules from my pr by simply importing them
    imports = [
      # assuming you copied the paths from my first point in `/tmp/crowdsec-modules/`
      /tmp/crowdsec-modules/crowdsec.nix
      /tmp/crowdsec-modules/crowdsec-firewall-bouncer.nix
    ];

    config = {
      services.crowdsec.package = crowdsec-package;
    };
  }
  ```
3. Now the way how to configure the crowdsec module has changed. Currently, the only way to see all options is to read the file itself (`/tmp/crowdsec.nix`).

I hope this help :eyes:

> Have you tried posting on [the prs ready for review thread](https://discourse.nixos.org/t/prs-ready-for-review/3032)?

https://emojis.tornaxo7.de/peepoYes.png See [here](https://discourse.nixos.org/t/prs-ready-for-review/3032/6654?u=tornaxo7)
