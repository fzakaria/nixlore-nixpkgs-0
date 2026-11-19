From: "oskardotglobal" <oskardotglobal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/pelican-panel: enable plugin support
Date: Thu, 19 Nov 2026 10:45:34 +0000
Message-ID: <589604.c7006845061@nixpkgs.nixlore.dev>
In-Reply-To: <589604@nixpkgs.nixlore.dev>
References: <589604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589604#issuecomment-7006845061
X-GitHub-Login: oskardotglobal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> So installing plugins just straight up modify the `www/` folder on disk, which poses a problem with nixos upgrades for instance since we nuke that directory and reinstall from the package on an update.

We could do something like `services.nextcloud.appstoreEnable` and `services.nextcloud.extraApps` if Pelican supports installing plugins via artisan; we would just run the artisan commands to set up the plugins during setup and then have the plugin installer be disabled inside the panel. This might be something worth discussing with the upstream maintainers.
