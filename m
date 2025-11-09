From: "johnrichardrinehart" <johnrichardrinehart@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] feat: add module option `extraFsOptions` to `.amazonImage` for use with `make-disk-image`
Date: Sun, 09 Nov 2025 18:30:42 +0000
Message-ID: <458868.c3508662623@nixpkgs.nixlore.dev>
In-Reply-To: <458868@nixpkgs.nixlore.dev>
References: <458868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458868#issuecomment-3508662623
X-GitHub-Login: johnrichardrinehart
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Sure. We can get this or that PR merged if it's fixing a serious issue you're running into. @ElvishJerricco you have an opinion which PR to pursue?

Eh, "serious" is kind of subjective, haha. We're running into issues in production where our EC2 instances are exhausted on inodes while the filesystem is using <20% of available space. There are a bunch of other potential routes forward (maybe `auto-optimise-store` is off and could save us by hard-linking a bunch of identical things or maybe `local-overlay-store` could help or maybe there's something outside of `/nix/store` that's messing us up considering we haven't done a deep dive).

I've used this PR's changes in a development branch to prove out an AMI whose `/nix/store` has ~16x inode capacity, which might be a good direction for us. But, the nature of this PR is that the exact args to `mkfs.(ext4|vfat|btrfs|etc.)` aren't structured/constrained, so the door would be open for other use cases apart from those that support us.

@ElvishJerricco I took a look at that PR you linked - thanks for sharing that. But, this PR is trying to affect `nixos/maintainers/scripts/ec2/amazon-image.nix` which doesn't rely on `nixos/lib/make-ext4-fs.nix` AFAICT. So, would that save me/us, here (like, is it an interchangeable change set for this PR or is it just a similar PR supporting other folks)? That looks like a similar code path which isn't used in the `.amazonImage` generation flow.

Maybe @arianvp's `systemd-repart` effort would take advantage of `nixos/lib/make-ext4-fs.nix`. But, considering that _both_ things would need to land _and_ the current logic for `.amazonImage` would need to be torn down then, unless there's some good reason we _shouldn't_ include this work, I'd say just give the people another knob, for now.

If anything, this PR should support the `systemd-repart` development effort by calling out configuration/support that would be required with that image generation flow. So, might be a good idea to land it just to cement the expected API for "`.amazonImageNG`" (understand that the `systemd-repart` work is likely to live under `.amazonImage` and directly replace the current logic - just saying, though).
