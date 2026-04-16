From: "squat" <squat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linkding: init at v1.45.0
Date: Thu, 16 Apr 2026 21:55:47 +0000
Message-ID: <509346.rc3096594138@nixpkgs.nixlore.dev>
In-Reply-To: <509346.rc3095390810@nixpkgs.nixlore.dev>
References: <509346@nixpkgs.nixlore.dev> <509346.rc3095390810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509346#discussion_r3096594138
X-GitHub-Login: squat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/linkding.nix b/nixos/modules/services/web-apps/linkding.nix
> @@ -0,0 +1,404 @@
> [...]
> +      };
> +
> +      # Main WSGI service — starts after setup completes.
> +      systemd.services.linkding = {
> +        description = "linkding bookmark manager";
> +        wantedBy = [ "multi-user.target" ];
> +        after = [ "linkding-setup.service" ];
> +        requires = [ "linkding-setup.service" ];

hmm I've never used `After`/`Requires` in that manner. Can you point me to docs that indicate that behavior?

From the systemd-unit docs for `After=` (https://www.freedesktop.org/software/systemd/man/latest/systemd.unit.html?__goaway_challenge=meta-refresh&__goaway_id=a6d6ccc58e0c5a2eb86a63fb0db4b426&__goaway_referer=https%3A%2F%2Fwww.google.com%2F#Before=) I read:
>Note that those settings are independent of and orthogonal to the requirement dependencies as configured by Requires=, Wants=, Requisite=, or BindsTo=.

The docs align with my own understanding that `After=` will _not_ implicitly instruct systemd to pull in other units. It will only order the units if both of them are already being pulled in, e.g. by a common target like `multi-user.target`.

I tested out your suggestion and removed `Requires=linkding-setup.service` from both `linkding.service` and `linkding-background-tasks.service` but when I do that, the `linkding-setup` service never starts, which means that `linkding.service` also fails to start.

The following code block was my test:
```shell
# 1. activate a system with the `linkding` service enabled
sudo nixos-rebuild test --flake . --override-input nixpkgs /home/squat/src/nixpkgs

# 2. note that `linkding-setup.service` will start but only because the current design of this
# NixOS module marks it as wanted-by `multi-user.target` (this should actually be removed):
systemctl is-active linkding-setup.service
# -> active

# 3. stop all linkding services
systemctl stop linkding.service linkding-setup.service linkding-background-tasks.service

# 4. start `linkding.service` by itself
systemctl start linkding.service

# 5. check if linkding-setup.service started; it will show as inactive:
systemctl is-active linkding-setup.service
# -> inactive
```
This matches with the documentation IMO. If you have no objections, I'm going to leave the `Requires=` settings in there :heart:
