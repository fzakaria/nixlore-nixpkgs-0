From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: nixosTests.installer.switchToByAttr and nixosTests.installer.switchFromByAttrToFlake
Date: Sun, 31 May 2026 11:51:24 +0000
Message-ID: <492510.c4586601327@nixpkgs.nixlore.dev>
In-Reply-To: <492510@nixpkgs.nixlore.dev>
References: <492510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/492510#issuecomment-4586601327
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I suspect they've been broken for a long time.
There's more history to this, but most relevantly, `nix-path = ""` does not disable the default channel locations and it's not even set anymore.
- Since https://github.com/NixOS/nix/pull/11079
- Since #323613
- Somewhat confirmed by https://github.com/NixOS/nix/issues/13849#issuecomment-3232104508

https://github.com/NixOS/nix/pull/11079 was already a heroic effort to make the option behave more consistently while balancing requirements. There's no juice left to squeeze in that option's behavior.

Probably the more sane fix would be to add another option in Nix (`nix-path-add-channels`? https://github.com/NixOS/nix/issues/15944) whose purpose is to specifically and explicitly remove the default channel locations from the lookup path.

I've also consider a more general option like `stateless` or something that would do this, disable all flake registries and set `lint-absolute-path-literals = fatal`, but that would make the settings situation worse again.
We could much more easily add `nix.stateless = true;` on the NixOS side and let that also control the not-quite-nix-itself behaviors like channel installation on `nixos-install`.
