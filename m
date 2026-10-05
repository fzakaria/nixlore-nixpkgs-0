From: "mrdev023" <mrdev023@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nextcloudPackages: add assistant
Date: Mon, 05 Oct 2026 07:54:22 +0000
Message-ID: <568349.c5990384519@nixpkgs.nixlore.dev>
In-Reply-To: <568349@nixpkgs.nixlore.dev>
References: <568349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568349#issuecomment-5990384519
X-GitHub-Login: mrdev023
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Extra notes, when we enable assistant, 

I need to add this systemd service

```nix
# Required for Nextcloud Assistant to be ran in "real time"
  systemd.services.nextcloud-taskprocessing-worker = {
    description = "Nextcloud TaskProcessing worker";
    after = [
      "nextcloud-setup.service"
      "postgresql.target"
    ];
    wants = [ "nextcloud-setup.service" ];
    wantedBy = [ "multi-user.target" ];
    serviceConfig = {
      Type = "simple";
      User = "nextcloud";
      ExecStart = "${lib.getExe cfg.occ} taskprocessing:worker -v -t 60";
      Restart = "always";
      RestartSec = 2;
      StartLimitIntervalSec = 60;
      StartLimitBurst = 20;
    };
  };
```

The "ai task" is processed during the call of taskprocessing:worker
