From: "gaelj" <gaelj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/crowdsec: refactor sprint
Date: Tue, 29 Sep 2026 17:01:53 +0000
Message-ID: <535319.c5894867983@nixpkgs.nixlore.dev>
In-Reply-To: <535319@nixpkgs.nixlore.dev>
References: <535319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535319#issuecomment-5894867983
X-GitHub-Login: gaelj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > After a new rebuild I'm also getting this. Not sure if it went unnoticed on the last rebuild:
> > ```
> > sept. 24 19:06:04 aero-server crowdsec-firewall-bouncer-register-start[2447914]: Checking bouncer registration...
> > sept. 24 19:06:04 aero-server crowdsec-firewall-bouncer-register-start[2448668]: Error: while setting up trace directory: mkdir /var/lib/crowdsec: file exists
> > sept. 24 19:06:04 aero-server crowdsec-firewall-bouncer-register-start[2447914]: Bouncer not registered
> > sept. 24 19:06:04 aero-server crowdsec-firewall-bouncer-register-start[2447914]: Remove any previously saved API key
> > sept. 24 19:06:04 aero-server crowdsec-firewall-bouncer-register-start[2449063]: rm: cannot remove '/var/lib/crowdsec-firewall-bouncer-register/api-key.cred'>
> > sept. 24 19:06:04 aero-server systemd[1]: crowdsec-firewall-bouncer-register.service: Main process exited, code=exited, status=1/FAILURE
> > ░░ Subject: Unit process exited
> > ```
> >
> >
> >
> >
> >
> >
> >
> >
> >
> >
> >
> > I was able to get both services (with crowdsec-setup) clean again with
> > ```
> >  sudo systemctl stop crowdsec.service crowdsec-firewall-bouncer.service crowdsec-setup.service crowdsec-update-hub.timer crowdsec-blocklist-import.timer crowdsec-blocklist-import.service
> >  sudo rm -rf /var/lib/crowdsec-firewall-bouncer-register /var/lib/private/crowdsec-firewall-bouncer-register /var/lib/crowdsec /var/lib/private/crowdsec /etc/crowdsec
> >  sudo systemd-tmpfiles --create
> >  sudo systemctl start crowdsec.service crowdsec-firewall-bouncer.service crowdsec-setup.service crowdsec-update-hub.timer crowdsec-blocklist-import.timer crowdsec-blocklist-import.service
> > ```
>
> eh... that's... interesting? <.< Do you have a suggestion how I can reproduce it?

Ok never mind, the problem was on my side: I had not adapted my module for crowdsec-blocklist-import since I recently started using this branch of crowdsec (I was still using a very old version of your initial PR, which worked perfectly for me - until recently). Here's the fix if you're interested (ai generated) https://github.com/gaelj/nixpkgs/commit/eedef9e0772de851be9ed901f332087af2bb901c
Thanks again for your work here. I hope it gets merged before 26.11.
