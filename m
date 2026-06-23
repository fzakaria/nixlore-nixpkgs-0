From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_Request:_stalwart_0.15.5_=E2=86=92_0.16.0_(+ui,spamr?= =?utf-8?q?ules)?=
Date: Tue, 23 Jun 2026 01:27:29 +0000
Message-ID: <511880.c4774758972@nixpkgs.nixlore.dev>
In-Reply-To: <511880@nixpkgs.nixlore.dev>
References: <511880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/511880#issuecomment-4774758972
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Are there any objections to creating a new stalwart module that is only compatible with 0.16.x and greater? I think it will allow for a much easier migration path between 0.15.x to 0.16.x and make it easier to maintain going forward since we do not have to carry the backwards compatibility debt.

I'd really rather not have to deal with separate options. `stateVersion` results in not particularly pretty modules, but that's for a reason. If you want to go down that kind of path, consider having a bunch of `mkIf`s merged together for every relevant Stalwart version, or have separate files with toplevel `mkIf` that are included by one module that defines the `services.stalwart` option.

I would propose that we just _always_ have a oneshot service exposed that does that song and dance to transfer state to the latest stalwart and saves it to some folder in `/var`. Or gate it behind something like `services.stalwart.migration.enable` and have the "to" stalwart also configurable.
