From: "TornaxO7" <TornaxO7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/crowdsec: add hub.updateOnStart for hermetic deploys
Date: Thu, 12 Nov 2026 23:37:53 +0000
Message-ID: <586947.c6839167329@nixpkgs.nixlore.dev>
In-Reply-To: <586947@nixpkgs.nixlore.dev>
References: <586947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586947#issuecomment-6839167329
X-GitHub-Login: TornaxO7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The failure combines badly with the
DynamicUser + StateDirectory semantics of the
crowdsec-firewall-bouncer-register service, which migrates
/var/lib/crowdsec → /var/lib/private/crowdsec under the dynamic
user.

What? The `crowdsec-firewall-bouncer-register` service doesn't use the `StateDirectory` anymore.

> After that migration, (...)

which migration?

> This blocks pkgs.testers.nixosTest-based integration testing of
the services.crowdsec module (test VMs have no network by
default) and affects air-gapped / DNS-strict / pre-network-online
deployments in production.

So you mean that you aren't able to run the nixos tests on your machine?
