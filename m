From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/nextcloud: Nextcloud home directory not automatically created, when specified non-default `home` directory,
Date: Sun, 20 Sep 2026 14:27:33 +0000
Message-ID: <538078.c5750410765@nixpkgs.nixlore.dev>
In-Reply-To: <538078@nixpkgs.nixlore.dev>
References: <538078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/538078#issuecomment-5750410765
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's interesting because I can't reproduce this actually with

```nix
{
  users.users.maintenance.isNormalUser = true;
  users.groups.maintenance = {};
  systemd.tmpfiles.rules = [
          "d /var/lib/test123 0750 maintenance maintenance -"
          "z /var/lib/test123 0750 maintenance maintenance --"
  ];
}
```

cc @NixOS/systemd not the first time tmpfiles is not running when people expect it to, so something for you to potentially look into? 🤔
