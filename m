From: "PatrickDaG" <PatrickDaG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] homebox: 0.25.0 -> 0.26.2
Date: Tue, 16 Jun 2026 11:34:21 +0000
Message-ID: <532071.r4505589307@nixpkgs.nixlore.dev>
In-Reply-To: <532071@nixpkgs.nixlore.dev>
References: <532071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532071#pullrequestreview-4505589307
X-GitHub-Login: PatrickDaG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Thank you for this. I have a few small nits and two larger points.

1. I think automatically generating this would be quite nice, but I see your point in not suddenly invalidating all existing API key. I think gating this behind some `stateVersion` check would be a nice solution. E.g. people on 26.05 or lower have to set it explicitely whereas new installs starting with 26.11 do not and will get a generated one.
2. It would be nice to have a more generic secrets solution, that can be used to read any config value from file, not just this one. E.g. allow people to set `settings.HBOX_API_KEY_PEPPER._file = /run/lol/pfeffer`. I think there are existing modules that do this  or something similar [1](https://github.com/NixOS/nixpkgs/blob/3e41b24abd260e8f71dbe2f5737d24122f972158/nixos/modules/services/web-apps/bookstack.nix#L20),[2](https://github.com/NixOS/nixpkgs/blob/3e41b24abd260e8f71dbe2f5737d24122f972158/nixos/modules/services/web-apps/firefly-iii.nix#L20). But this is not a blocker, just would be nice to have, if we add secrets anyway.
