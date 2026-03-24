From: "jlamur" <jlamur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/bind: fix check of config file
Date: Tue, 24 Mar 2026 17:58:35 +0000
Message-ID: <501959.c4120308831@nixpkgs.nixlore.dev>
In-Reply-To: <501959@nixpkgs.nixlore.dev>
References: <501959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501959#issuecomment-4120308831
X-GitHub-Login: jlamur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @Luflosi,

 > Am I getting an error because I'm setting `services.bind.zones."example.org".file = "/var/lib/bind/zones/example.org.zone"`, which `named-checkconf` can't read?

Yes, that is exactly what is happening. `named-checkconf` runs in the nix sandbox. Since you use a systemd unit to generate this configuration at runtime, there is no way `named-checkconf` could read that zone configuration at build time.

> Is this an unusual configuration? Or am I doing something else incorrectly?

You are not doing anything wrong. I would not call that unusual even though most people will probably not generate their zones like you did. [I anticipated that this change could break some people's configuration](https://github.com/NixOS/nixpkgs/pull/501959#issuecomment-4103530511) ([Mindavi also did](https://github.com/NixOS/nixpkgs/pull/501959#issuecomment-4106534679)), sorry that you had to do extra work to identify the problem.

Just use `services.bind.checkConfig = false;` as you did and you will be fine. Just an FYI, this change was merged on the unstable branch/channel so it should not affect people using stable channels.
