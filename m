From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] meshtasticd: build from source, nixos/meshtastic: init
Date: Tue, 09 Dec 2025 01:55:30 +0000
Message-ID: <466509.r3554911771@nixpkgs.nixlore.dev>
In-Reply-To: <466509@nixpkgs.nixlore.dev>
References: <466509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466509#pullrequestreview-3554911771
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

looks good, though just a few questions on my end:

- should we drop the `DynamicUser` `substituteInPlace` from the `meshtasticd` package definition so the `systemd` unit provided by the package matches what we have here? _or_ should we go with a `DynamicUser` and include `SupplementaryGroups` in our service so we don't need a `meshtasticd` user/group?
- if you answered "yes" on any of the above questions then should we add `systemd.packages = [ cfg.package ];` to the module so the `systemd` unit provided by the package is included in our system? that would result in less `nix` required, though at the cost of a slightly more complicated module :sweat_smile:

as-is i think this module looks good and the above questions are no obstacle - if @drupol is ready i suggest we merge - please let us know Pol

and thanks for this module... looks very interesting! i might have to pick up a card and try this out :smile:

Reviewed-by: aanderse <aanderse@users.noreply.github.com>
