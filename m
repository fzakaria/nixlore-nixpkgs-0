From: "eyJhb" <eyJhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/nextcloud: override.config.php still garbage collected
Date: Mon, 22 Dec 2025 14:17:20 +0000
Message-ID: <471903.c3682272712@nixpkgs.nixlore.dev>
In-Reply-To: <471903@nixpkgs.nixlore.dev>
References: <471903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/471903#issuecomment-3682272712
X-GitHub-Login: eyJhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's a way to reproduce it, but not a nice way. If I knew how to do it consistently, I would have written how instead :)

Full Nextcloud config.

```nix
{ config, pkgs, ... }:

{
  services.nextcloud = {
    enable = true;
    hostName = "nextcloud.domain.dk";
    package = pkgs.nextcloud32;

    maxUploadSize = "8G";

    # use backup dir for any data
    datadir = "/media/nextcloud";

    # generate links with https
    https = true;

    # load redis module
    configureRedis = true;
    caching = {
      redis = true;
      apcu = true;
    };

    # autoupdate apps
    autoUpdateApps.enable = true;

    # database
    database.createLocally = true;
    config.dbtype = "pgsql";

    # setup a administration user
    config.adminuser = "admin";
    config.adminpassFile = toString config.secrets.files.ncAdminPassword.file;

    settings = {
      preview_imaginary_url = "http://${config.services.imaginary.address}:${builtins.toString config.services.imaginary.port}";
      enabledPreviewProviders = [
        ''OC\Preview\Imaginary''
      ];

      # set default region, so it will stop complaining
      "default_phone_region" = "DK";
    };
  };

  services.imaginary = {
    enable = true;
    settings = {
      return-size = true;
      enable-url-source = true;
    };
  };

  # enable SSL on nextcloud
  services.nginx.virtualHosts."${config.services.nextcloud.hostName}" = {
    forceSSL = true;
    enableACME = true;
  };

  # setup a system user to ensure static UID/GID
  users = {
    users.nextcloud = {
      uid = 1001;
      isSystemUser = true;
    };
    groups.nextcloud = {
      gid = 997;
      members = [ config.users.users.nextcloud.name ];
    };
  };

  # ensure that our state is kept
  environment.persistence.root.directories = [
    config.services.nextcloud.home
  ];

  # setup our secrets
  secrets.files = {
    ncAdminPassword = {
      file = ../../secrets/srtoffee/nextcloud.pass;
      user = config.users.users.nextcloud.name;
    };
  };
}
```

```
> cat /etc/fstab | grep -i nextcloud
rbackup/nextcloud /media/nextcloud zfs defaults 0 0
/state/root/var/lib/nextcloud /var/lib/nextcloud auto x-systemd.requires-mounts-for=/state/root,bind,X-fstrim.notrim 0 0
```
