From: "undefined-landmark" <undefined-landmark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/qBittorrent: add configFile option
Date: Fri, 24 Jul 2026 19:34:34 +0000
Message-ID: <545150.c5073674822@nixpkgs.nixlore.dev>
In-Reply-To: <545150@nixpkgs.nixlore.dev>
References: <545150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545150#issuecomment-5073674822
X-GitHub-Login: undefined-landmark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm. I gave it a shot myself:

```
  services.qbittorrent.enable = true;

  sops.secrets.test_qbit_conf = {
    mode = "0440";
    owner = config.services.qbittorrent.user;
    group = config.services.qbittorrent.group;
    path = "${config.services.qbittorrent.profileDir}/qBittorrent/config/qBittorrent.conf";
  };
```

Although it works. It's not as convenient as I hoped. The service needs to be manually restarted when there are changes to the config. Additionally the symlink is overwritten by qbit. So all in all a bit cumbersome, I do agree.

Maybe taking one step back. Do we want a way to pass a `configFile`, or do we actually want a way to pass secrets via files? If we want to pass secrets via files, maybe we can revive https://github.com/NixOS/nixpkgs/pull/501463.
