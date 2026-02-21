From: "loynoir" <loynoir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lemurs: `lemurs` + `labwc` cannot login
Date: Sat, 21 Feb 2026 05:25:00 +0000
Message-ID: <489407.c3938202363@nixpkgs.nixlore.dev>
In-Reply-To: <489407@nixpkgs.nixlore.dev>
References: <489407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/489407#issuecomment-3938202363
X-GitHub-Login: loynoir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Although not like archlinux, lemurs + labwc is zero config, seems done by logind.

When under nixos, the missing piece is user with group `seat`.

```nix
users = {
  users = {
    reproduce = {
      extraGroups = [
        # `ps -ef | grep seat`
        # `services.seatd.group`
        # https://wiki.archlinux.org/title/Labwc
        "seat"
      ];
    };
  };
};
```
