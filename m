From: "woffs" <woffs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Missing configuration profile option for FRR
Date: Mon, 21 Jul 2025 10:10:30 +0000
Message-ID: <426912.c3096033834@nixpkgs.nixlore.dev>
In-Reply-To: <426912@nixpkgs.nixlore.dev>
References: <426912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/426912#issuecomment-3096033834
X-GitHub-Login: woffs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It does not actually behave exactly the same though. I spent several hours trying to figure out why my setup worked on 1 machine (running proxmox) and not on the other (using nixos). Even setting `frr defaults` in the config did not solve the issue, but (did show me through vtysh config printing what was different between the two).

Documentation says `The value specified on the command line is only a pre-set and any frr defaults statement in the configuration will take precedence` though.

> That is possible, but FRR requires that all daemons get the same value, meaning this is likely to cause issues if you forget 1.

That's just a workaround for now.

> Another option would be a general `service.frr.daemonsExtraConfig` or something that is just added to the daemons file. That way if there are other features in that file that has yet to be nixified, there's an escape hatch.

Just lines to be appended to `/etc/frr/daemons` or options to be appended to all daemon_options lines or both?
