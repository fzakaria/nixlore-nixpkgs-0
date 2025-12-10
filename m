From: "alois31" <alois31@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/lix: init
Date: Wed, 10 Dec 2025 19:07:21 +0000
Message-ID: <469067.rc2607889862@nixpkgs.nixlore.dev>
In-Reply-To: <469067.rc2606630058@nixpkgs.nixlore.dev>
References: <469067@nixpkgs.nixlore.dev> <469067.rc2606630058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469067#discussion_r2607889862
X-GitHub-Login: alois31
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/lix.nix b/nixos/modules/programs/lix.nix

The reason why it is in `nixos/modules/programs` is because the intent is to be a starting point for a bigger Lix module, which governs more aspects of Lix (like settings, in particular remote builder configuration in the near future). So it doesn't really make sense in `nixos/modules/services` to me, since Lix is not a service, but a program that happens to need a daemon for some operation. That it starts as a fork of `nix-daemon.nix` is more of a coincidence since that's where changes will be likely needed in the short term (due to https://gerrit.lix.systems/c/lix/+/4719).

Regarding the code reuse, the modules in the linked PR look a lot larger than here. There will be more divergence in the future due to for example the remote builder configuration changes. In addition, due to the significant user base (the [2024 survey results](https://discourse.nixos.org/uploads/default/original/3X/2/c/2c7d295ff7ad99d88f6b85b31b487420c0898fd2.jpeg) indicate around 10%) and the fact that the Nix modules are not leaf modules (that is, other modules read and write their settings) a lot of care should be taken around backwards compatibility, keeping breaking changes to a minimum, and in particular not breaking things silently. In particular, this is the reason for the gradual approach, where options from the `nix.*` tree keep getting read at first.
