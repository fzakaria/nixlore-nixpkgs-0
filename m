From: "vacy" <vacy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/services.nextcloud.notify_push: push server can't connect to the Nextcloud server
Date: Sat, 18 Apr 2026 12:52:23 +0000
Message-ID: <500282.c4273696300@nixpkgs.nixlore.dev>
In-Reply-To: <500282@nixpkgs.nixlore.dev>
References: <500282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/500282#issuecomment-4273696300
X-GitHub-Login: vacy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Split7fire
I am working on a configuration without notify push configured by the nixos-nextcloud module.
But rather pull that one from docker: https://hub.docker.com/r/icewind1991/notify_push
By the looks he is an employee  of nextcloud.

config I got so far.
```
  virtualisation.oci-containers.containers = {
    "nextcloud-notify_push" = {
      image = "icewind1991/notify_push:1.3.1";
      autoRemoveOnStop = false;
      autoStart = true;
      pull = "newer";
      environment = {
        NEXTCLOUD_URL="https://URL";
        DATABASE_URL="postgres://user:pass@10.88.0.1/nextcloud";
        REDIS_URL="redis+unix:///run/redis-nextcloud/redis.sock";
      };
      volumes = [ "/run/redis-nextcloud/:/run/redis-nextcloud/" ];
      ports = [ "7867:7867" ];
    };
  };
```
You'll need to:
- reconfigure postgres with a new user to read your database and grant access from remote via tcp.
- open the ports in your firewall
- add the reverse proxy config to nginx for the /push/ location
- add the docker container to trusted reverseproxys of nextcloud

Unfortunately the docker image author didnt update the latest tag, it still resolves to the deprecated version, thatfor I pinned the image to :1.3.1 above.
screenshot: https://github.com/user-attachments/assets/80874953-0f39-4402-a748-e4b6b0e33f2b

It might be the better idea to disable automatic app updates in your nixos config and create a new systemd timer unit to for loop through your apps, update them while excluding the notify_push app, quick draft here. I am monitoring this for the next couple of app updates.
```
systemd.services.nextcloud-update-apps = {
    script = ''
      export PATH=$PATH:/run/current-system/sw/bin/
      read -a apps <<< $(nextcloud-occ app:update --all --showonly | awk '{print $1}' | sed '/notify_push/d')
      for each in $apps; do app=$(nextcloud-occ app:update --showcurrent $each); curl -s -o /dev/null -d $app https://ntfy.monitoring/host; done
### dont update yet, just inform me about an update
      exit 0
    '';

    description = "nextcloud-update-apps.";
    path = with pkgs; [ curl gawk ];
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
