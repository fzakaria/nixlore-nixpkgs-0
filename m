From: "nyarla" <nyarla@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/calibre-web: could not enable to calibre-web service on master branch
Date: Tue, 09 Sep 2025 23:04:55 +0000
Message-ID: <441359.c3272555385@nixpkgs.nixlore.dev>
In-Reply-To: <441359@nixpkgs.nixlore.dev>
References: <441359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/441359#issuecomment-3272555385
X-GitHub-Login: nyarla
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@stepbrobd

Sorry, I write to wrong workaround, and your workaround works fine.

My *real* current configuration is:

```nix
  # calibre
  systemd.services.calibre-web.after = [ "automount-encrypted-usb-device.service" ];
  systemd.services.calibre-web.serviceConfig.environment = lib.mkForce "";
  systemd.services.calibre-web.serviceConfig.Environment =
    lib.mkForce "CACHE_DIR=/home/nyarla/.cache/calibre-web";
  services.calibre-web = {
    enable = true;
    user = "nyarla";
    group = "users";
    listen = {
      ip = "127.0.0.1";
      port = 40001;
    };
    options = {
      calibreLibrary = "/persist/data/14887bd8-3e3c-4675-9e81-9027a050cdf7/Calibre";
    };
  };
```

I used `lib.mkForce` and included env name to `Environment` variable.
(I think my configuration may includes some mistake about workarounds)

And I tried to rewrite this configuration like below, it works fine:

```nix
  systemd.services.calibre-web.serviceConfig.environment = lib.mkForce "";
  systemd.services.calibre-web.environment.CACHE_DIR = "/home/nyarla/.cache/calibre-web";
```

NOTE: I changed `user` and `group` for sharing calibre database between calibre gui and calibre-web
