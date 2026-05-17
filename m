From: "BulbaWarrior" <BulbaWarrior@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/blueman: define services in nix
Date: Sun, 17 May 2026 21:08:12 +0000
Message-ID: <517250.c4472508986@nixpkgs.nixlore.dev>
In-Reply-To: <517250@nixpkgs.nixlore.dev>
References: <517250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517250#issuecomment-4472508986
X-GitHub-Login: BulbaWarrior
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just adding some final thoughts:
> I don't agree with this approach. We should prioritize using the systemd units provided by official packages unless issues arise.

There is an issue: current implementation does not enable the user services, so they do not start with the graphical session. The only way right now (without relying on home-manager) is to enable them imperatively, which IMO defeats the purpose on nixOS.


> This only increases maintenance overhead. Are you going to keep it in sync whenever upstream makes changes?

Yes, the solution is not perfect, but looking the upstream, it seems that the units in question are very minimal and have not been changed in 6-11 years:
https://github.com/blueman-project/blueman/blob/main/data/configs/blueman-applet.service.in
https://github.com/blueman-project/blueman/blob/main/data/configs/blueman-manager.service.in
https://github.com/blueman-project/blueman/blob/main/data/configs/blueman-mechanism.service.in
So to me, the maintenance overhead seems quite reasonable, given that it fixes an (admittedly rather small) bug, but you do you I guess
