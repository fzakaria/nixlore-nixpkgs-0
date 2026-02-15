From: "gaelj" <gaelj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/crowdsec: refactor architecture
Date: Sun, 15 Feb 2026 17:14:59 +0000
Message-ID: <446307.c3904851025@nixpkgs.nixlore.dev>
In-Reply-To: <446307@nixpkgs.nixlore.dev>
References: <446307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446307#issuecomment-3904851025
X-GitHub-Login: gaelj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's odd, @peterkmet as I don't have any issues with capi registration nor firewall bouncer registration, starting from a clean slate. And I tested that many many times.

Did you delete all prior crowdsec config and state before using the new commit ?

Would you mind sharing your config (cs and csfwb) and the logs of  crowsec-setup and crowdsec-firewall-bouncer-register?

Ideally would you mind reinstalling on a cleaned system ?

after deleting /etc/crowdsec, /etc/var/private/crowdsec and /etc/var/private/crowdsec-firewall-bouncer, run systemctl start crowsec-setup and systemctl start crowdsec-firewall-bouncer-register. Finally run journalctl -xeu on these 2 services and post the output in this thread if they still fail.

EDIT

The commit you're using dates from 3 weeks from now. Current latest commit is 4b22b83a03d06508e46cfda55cbf3e2598467282. So that explains it: `cscli capi register` indeed didn't work at the time but it's fixed now (as well as `cscli console enroll`). The firewall bouncer was fixed as well.
