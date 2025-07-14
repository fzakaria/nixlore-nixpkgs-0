From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/nextcloud: Passwords app crashes
Date: Mon, 14 Jul 2025 21:54:46 +0000
Message-ID: <425060.c3071155969@nixpkgs.nixlore.dev>
In-Reply-To: <425060@nixpkgs.nixlore.dev>
References: <425060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/425060#issuecomment-3071155969
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Cannot reproduce with

```nix
{
  test = { pkgs, ... }: {
    services.nextcloud = {
      enable = true;
      hostName = "localhost";
      config.dbtype = "sqlite";
      config.adminpassFile = "${pkgs.writeText "pw" "alarm23"}";
      extraApps = {
        passwords = pkgs.fetchNextcloudApp {
          appName = "passwords";
          appVersion = "2025.7.0";
          hash = "sha256-SVItAtFRO/CbZ203ZS86inCZ+ZpGy0NUS3y2Xj1b+LI=";
          license = "agpl3Plus";
          url = "https://git.mdns.eu/api/v4/projects/45/packages/generic/passwords/2025.7.0/passwords.tar.gz";
        };
      };
      extraAppsEnable = true;
    };
  };
}
```

Can you share which files live in your `/var/lib/nextcloud/config` and the contents of config.php/override.config.php (with sensitive values redacted, of course)?

Also, given the error seems to have happened in the UI, what were you doing specifically to trigger this? Cannot reproduce with a simple curl against the test system I just spun up at least.
