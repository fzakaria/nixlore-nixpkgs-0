From: "benjamindoron" <benjamindoron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/crowdsec: refactor architecture
Date: Tue, 16 Dec 2025 20:54:27 +0000
Message-ID: <446307.r3584901238@nixpkgs.nixlore.dev>
In-Reply-To: <446307@nixpkgs.nixlore.dev>
References: <446307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446307#pullrequestreview-3584901238
X-GitHub-Login: benjamindoron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, thank you for working on this! These options were easier for me to understand while I set up CrowdSec myself.

I encountered two issues though:
- When downloading collections, etc, the service fails to create the directory /etc/crowdsec/collections/ unless `confDir` is added to the `systemd.tmpfiles.settings` section. This is because /etc/crowdsec/ would be owned by root otherwise. This is probably unnecessary with https://github.com/NixOS/nixpkgs/pull/446307#issuecomment-3344070875 or https://github.com/NixOS/nixpkgs/pull/446307/files#r2616386920.
- Despite being a member of the `systemd-journal` group, the service is unable to read other service's logs declared as acquisitions. This is because `PrivateUsers = true;` effectively sandboxes the service away from the other group memberships its user has.

Some other ideas I had:
- ~~I like making my system completely declarative, so it would be nice to make both the CAPI/LAPI registration declarative too. Adding a `cscli machines add` line to the startup script could allow this (probably in a block checking if the DB is present). But it might mean exposing secrets in the Nix store. With appropriate sandboxing, I'm comfortable enough with this for the convenience it gives, but I know it's frowned upon. Thoughts?~~ Oh, I see. With `services.crowdsec.settings.general.api.client.credentials_path` not overridden, or set to a path that doesn't exist, that happens during setup.
- Instead of calling `sudo` to run `cscli`, thoughts on giving it a wrapper? This would allow other users to interface with the server though.
