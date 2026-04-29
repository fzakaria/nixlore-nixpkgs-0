From: "vacy" <vacy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/services.nextcloud.notify_push: push server can't connect to the Nextcloud server
Date: Wed, 29 Apr 2026 09:20:50 +0000
Message-ID: <500282.c4342366359@nixpkgs.nixlore.dev>
In-Reply-To: <500282@nixpkgs.nixlore.dev>
References: <500282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/500282#issuecomment-4342366359
X-GitHub-Login: vacy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Split7fire
so i've come up with this final solution.
But it might run into a problem as soon as nixpkgs get an update to notify_push since the nextclouds own app would be older than the pendant from nixpkgs then...
```
  systemd.services.nextcloud-update-apps = {
    script = ''
      export PATH=$PATH:/run/current-system/sw/bin/
      read -a apps <<< `nextcloud-occ app:update --all --showonly | awk '{print $1}' | sed '/notify_push/d'`
      for each in $apps; do echo "updating $each"; nextcloud-occ app:update $each; done
      exit 0
    '';

    description = "nextcloud-update-apps.";
    path = with pkgs; [ gawk ];
    serviceConfig = {
      Type = "simple";
      User = "nextcloud";
    };
  };

  systemd.timers."nextcloud-update-apps" = {
  wantedBy = [ "timers.target" ];
    timerConfig = {
      OnCalendar = "*-*-* 03:30:00";
      Persistent = true;
      Unit = "nextcloud-update-apps.service";
    };
  };
```
