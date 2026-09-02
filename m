From: "EnovaMaker" <EnovaMaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/containers: allow separately configuring host and container iface name
Date: Wed, 02 Sep 2026 10:42:07 +0000
Message-ID: <557819.c5508301585@nixpkgs.nixlore.dev>
In-Reply-To: <557819@nixpkgs.nixlore.dev>
References: <557819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557819#issuecomment-5508301585
X-GitHub-Login: EnovaMaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

question (non-blocking): this interacts with #557511, which is open and adds this assertion to the same module:

    assertion = lib.all (name: (lib.stringLength name) <= 15) (lib.attrNames config.extraVeths);

That checks the attribute names. After this PR the name that actually reaches `ip link` and `--network-veth-extra` on the host side is `cfg.hostInterfaceName`, a plain `types.str` that only defaults to the attribute name — so it is unconstrained whenever it is set explicitly, which is the case this option exists for. A 20-character `hostInterfaceName` would pass that assertion. What happens after that I'm inferring from the threshold #557511 chose, not from having reproduced it.

If both land, the check would want the effective host names rather than the attribute names — something like:

    lib.all (v: (lib.stringLength v.hostInterfaceName) <= 15) (lib.attrValues config.extraVeths)

which also still covers the default case.

The two PRs need to know about each other; I don't know which lands first.

Disclosure: this comment was drafted with LLM assistance (Claude, via Claude Code). I read both diffs and the module's use of the interface name myself; I did not build or run the container tests, so the interaction above is from reading, not from reproducing it.
