From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/networking: TOCTOU bug in wpa_supplicant script
Date: Fri, 02 Jan 2026 09:03:08 +0000
Message-ID: <476115.c3704791599@nixpkgs.nixlore.dev>
In-Reply-To: <476115@nixpkgs.nixlore.dev>
References: <476115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/476115#issuecomment-3704791599
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> a restart policy on the systemd unit, which seems like it would trivially resolve this (and I think might also generally be a good idea).

Uhm, currently there is a udev rule which restart `wpa_supplicant` whenever a interface is added or removed. I think that adding `ACTION==change` would also pick up interface renames, which would solve the issue, but may have some unintended consequences (I'm not sure what else counts as a "change").

Otherwise, yes, adding a `Restart="on-failure"` with a timeout would work. I'm not sure why there isn't one already.
