From: "felixsinger" <felixsinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: redmine: Fails to start after update
Date: Sun, 18 Jan 2026 07:25:35 +0000
Message-ID: <481126.c3765010412@nixpkgs.nixlore.dev>
In-Reply-To: <481126@nixpkgs.nixlore.dev>
References: <481126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/481126#issuecomment-3765010412
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Maybe we should just add systemd-tmpfiles-setup.service as a dependency to the service config? Or is that rather a hack than a fix?

It seems that is exactly what was done for other services ... Not many though.

```
system/boot/binfmt.nix:        services.systemd-binfmt.after = [ "systemd-tmpfiles-setup.service" ];
security/pam.nix:              "systemd-tmpfiles-setup.service"
services/misc/omnom.nix:        "systemd-tmpfiles-setup.service"
services/misc/etebase-server.nix:        "systemd-tmpfiles-setup.service"
services/development/zammad.nix:        "systemd-tmpfiles-setup.service"
services/audio/hqplayerd.nix:        after = [ "systemd-tmpfiles-setup.service" ];
services/web-apps/nipap.nix:              "systemd-tmpfiles-setup.service"
services/web-apps/nipap.nix:              "systemd-tmpfiles-setup.service"
services/web-apps/froide-govplan.nix:            "systemd-tmpfiles-setup.service"
services/networking/avahi-daemon.nix:        "systemd-tmpfiles-setup.service"
services/networking/rpcbind.nix:      wants = [ "systemd-tmpfiles-setup.service" ];
services/networking/rpcbind.nix:      after = [ "systemd-tmpfiles-setup.service" ];
services/monitoring/librenms.nix:        "systemd-tmpfiles-setup.service"
```

Edit: There is `systemd-tmpfiles-resetup.service` too. Not sure which one should be used.
