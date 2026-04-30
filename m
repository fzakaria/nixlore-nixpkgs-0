From: "anund" <anund@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/blueman: blueman-applet systemd unit fails with bad-setting
Date: Thu, 30 Apr 2026 01:56:33 +0000
Message-ID: <514705.c4349131899@nixpkgs.nixlore.dev>
In-Reply-To: <514705@nixpkgs.nixlore.dev>
References: <514705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/514705#issuecomment-4349131899
X-GitHub-Login: anund
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/blueman-project/blueman/blob/main/data/configs/blueman-applet.service.in looks like the default service ships without a target. This has been the case for years. 

Nixos using overrides to do the service definition here is what allows the duplication of `Execstart`s causing the issue. Home-manager normally avoids this problem by defining it's own `.service` file. When nixos _also_ defines the service `systemd` loads the service file from home-manager in `~/.config/systemd/user` while applying the overrides from nixos is `/etc/systemd/user/`.

The additional `.service` definitions included when using `systemd.pacakges` are necessary to allow the applet to fully function. (for example: with just an applet service definition the enable/disable toggle in the applet will not function) 

To fix this issue:
- a target definition is necessary
- removing the extra `execstart` from the nixos service definition is necessary
- `systemd.packages` needs to stay (both nixos and home-manager depend on the _other_ service definitions shipped for the applet to properly function) 

To work around the issue:
- `services.blueman.withApplet = false` will still install the service and allowing it to be manually enabled/disabled using `systemctl`. The home-manager option `services.blueman-applet.enable` will start the applet but requires `withApplet = false`.
