From: "keysmashes" <keysmashes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/power-management: run powerUpCommands in service instead of stage2-init.sh and deprecate powerUpCommands
Date: Wed, 04 Mar 2026 19:53:50 +0000
Message-ID: <488429.c3999900087@nixpkgs.nixlore.dev>
In-Reply-To: <488429@nixpkgs.nixlore.dev>
References: <488429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488429#issuecomment-3999900087
X-GitHub-Login: keysmashes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Their ordering is ill-defined. Users are better off using an explicit systemd service.

I will say, this is a mildly irritating change that causes a bunch of churn for things where I don't really _care_ that the ordering is ill-defined; it was working just fine for my purposes for the past three years, and now I have to grovel through systemd documentation to figure out how to replace it. What was a one-line `powerManagement.powerUpCommands = "..."` is now, as far as I can tell, this 26-line mess:

```nix
{
  systemd.services = {
    init-on-boot = {
      wantedBy = [ "multi-user.target" ];
      restartIfChanged = false;
      serviceConfig = {
        Type = "oneshot";
        RemainAfterExit = true;
      };
      script = "...";
    };
    init-on-resume = {
      wantedBy = [ "sleep.target" ];
      before = [ "sleep.target" ];
      unitConfig = {
        StopWhenUnneeded = true;
      };
      serviceConfig = {
        Type = "oneshot";
        RemainAfterExit = true;
      };
      script = "${pkgs.coreutils}/bin/true";
      preStop = "...";
    };
  };
}
```
