From: "eccgecko" <eccgecko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/crowdsec: refactor sprint
Date: Mon, 29 Jun 2026 15:43:05 +0000
Message-ID: <535319.c4834367869@nixpkgs.nixlore.dev>
In-Reply-To: <535319@nixpkgs.nixlore.dev>
References: <535319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535319#issuecomment-4834367869
X-GitHub-Login: eccgecko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is there a regression on state permanence since switching to this new #535319 from #446307 ?

This refactor now seems to route _every_ managed directory through the systemd.tmpfiles rule ([**uppercase**] D type), **including** the runtime data directory `data_dir (/var/lib/crowdsec/data)`.

Seems that `D` directories have their contents removed whenever `systemd-tmpfiles` is run with the `--remove` option, which NixOS does on every boot and every new activation/switch.

So because the LAPI sqlite database (`${data_dir}/crowdsec.db`) is in that directory (and is not itself a declarative tmpfile entry), it seems that on this PR it ends up getting deleted.

If I understand correctly, this means bouncer registration, registered machines, CAPI engine identity, and local decisions all get destroyed on every reboot/nixos switch, whioch appears to be a regression from the previous PR #446307, which persisted
state via `StateDirectory=` and therefore survived reboots.

`nixos/tests/crowdsec/simple.nix` and `full.nix` only `wait_for_unit("multi-user.target")` and
assert `cscli bouncers list` is non-empty on the **first** boot. Neither tests reboots and re-checks, so
the data loss is outside current test coverage.

I think switching to using tmpfiles `d` [**lowercase**] is the fix for this, but I am not certain so this needs checking. For e.g., with d, changing the `data_dir` later leaves the old path behind (no automatic cleanup), but to me this seems preferable to deleting a live database.
