From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/opensnitch: remove IFD
Date: Sat, 16 May 2026 20:36:23 +0000
Message-ID: <521022.r4304200622@nixpkgs.nixlore.dev>
In-Reply-To: <521022@nixpkgs.nixlore.dev>
References: <521022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521022#pullrequestreview-4304200622
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I diffed this against old ruleset. Its almost looking good, but i noticed one difference:

`config.services.opensnitch.settings.Rules.Path` is `/etc/opensnitchd/rules/` on old IFD-based config.
`config.services.opensnitch.settings.Rules.Path` is `/var/lib/opensnitch/rules` on new config.

https://github.com/evilsocket/opensnitch/blob/f78177d6a5974c6abe2d513373d0e8e199bd237e/daemon/data/default-config.json#L32 defines the old default, and somehow that used to win over the nix-defined default.

Technically this is a change in behavior, though seeing as rules are stateful (can be edited at runtime e.g. in the gui), putting them in var is probably more appropriate. The difference here is `lib.mkDefault` winning against option default, and now option default is winning against the json default config.

Ran the test, looks generally fine. Test is failing on aarch64 due to ebpf allowed test failing, but i remember aarch64 ebpf being weird, that is certainly out of scope of the PR here.

Thank you for your work, i'll merge this once you confirm the effective change of default rule path being acceptable (i believe it is, but i want a confirmation on this before hitting the button).

Reviewed-by: GrimmTheShrimp <GrimmTheShrimp@users.noreply.github.com>
