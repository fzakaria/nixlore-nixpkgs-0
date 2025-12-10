From: "maevii" <maevii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/lix: init
Date: Wed, 10 Dec 2025 13:17:23 +0000
Message-ID: <469067.rc2606630058@nixpkgs.nixlore.dev>
In-Reply-To: <469067.patch.d82e12e0dd8f@nixpkgs.nixlore.dev>
References: <469067@nixpkgs.nixlore.dev> <469067.patch.d82e12e0dd8f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469067#discussion_r2606630058
X-GitHub-Login: maevii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/lix.nix b/nixos/modules/programs/lix.nix

I'm not involved in nix/lix maintenance at all so take my opinion with a grain of salt, but:

Shouldn't this be in `nixos/modules/services/system` next to the nix module? Forking something from there into `nixos/modules/programs` feels a bit dirty to me, and if the base `nix-daemon.nix` module itself has to check whether lix is enabled I think it'd make sense to just create a `lix-daemon.nix` or similar beside it.

Depending on how much lix will diverge in the future, it could also be cleaner to reuse most of the existing code in the vein of #447847 as a middle ground between cluttering `nix-daemon.nix` with `mkIf`s and fully forking it.
