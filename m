From: "gaelj" <gaelj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] crowdsec-firewall-bouncer: use cscli from the nix store instead of /run/current-system/sw/bin
Date: Mon, 05 Jan 2026 23:54:14 +0000
Message-ID: <476312.c3712508608@nixpkgs.nixlore.dev>
In-Reply-To: <476312@nixpkgs.nixlore.dev>
References: <476312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476312#issuecomment-3712508608
X-GitHub-Login: gaelj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hm... maybe try and change this:
>
> ```diff
> - StateDirectory = "crowdsec-firewall-bouncer-register";
> + StateDirectory = "crowdsec-firewall-bouncer-register crowdsec";
> ```
>
> This should add the `/var/lib/crowdsec` directory although I'm unsure if this is going to use the same `/var/lib/crowdsec` (`/var/lib/private/crowdsec` to be precise) as the `crowdsec.service` does. https://camo.githubusercontent.com/564925fca21ed6033216b97dc6c8ca8a4e01fccc3a6f678ce39771b40a9cd413/68747470733a2f2f746f726e61786f372e64652f656d6f6a69732f6d6f6e6b61486d6d2e706e67

Thanks. I also needed to add `"/var/lib/private/crowdsec"` to the `ReadWritePaths`. I double-checked and both changes are indeed needed to fix `/var/lib/private/crowdsec: No such file or directory` on `sudo systemctl start crowdsec-firewall-bouncer-register.service` + `sudo systemctl status crowdsec-firewall-bouncer-register.service`.

I believe this is good to go now.
