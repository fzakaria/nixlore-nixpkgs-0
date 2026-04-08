From: "Majiir" <Majiir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/pam: guard all cross-module dependencies
Date: Wed, 08 Apr 2026 00:22:02 +0000
Message-ID: <507727.c4202988608@nixpkgs.nixlore.dev>
In-Reply-To: <507727@nixpkgs.nixlore.dev>
References: <507727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507727#issuecomment-4202988608
X-GitHub-Login: Majiir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I appreciate this being split into a separate PR for PAM.

I don't agree with making this change. I'm sympathetic to the goal of making a smaller minimal profile, but I think this change sacrifices too much in service of that goal.

The right solution in my opinion is to decompose `pam.nix` such that modules may independently introduce PAM rules. For example, in an ideal world, the same module that defines `services.howdy` could define the `pam_howdy` rule, and `pam.nix` would never reference it. Unfortunately, doing that in a way that is ergonomic and composable is a Hard Problem to solve. (I'll admit that I could make a lot more progress if I could consistently get reviews on my `pam.nix` changes.) You can read a bit more about it in [this thread](https://discourse.nixos.org/t/what-do-you-want-from-pam-security-pam-in-nixos/33265), the comments on https://github.com/NixOS/nixpkgs/pull/255547, and the description of https://github.com/NixOS/nixpkgs/pull/420889.

Short of that, `pam.nix` really does depend on all these other modules. Adding `or false` everywhere allows some silent breakage that _should_ result in an eval error. (For example, if someone renames an attribute that `pam.nix` is reading but doesn't realize that `pam.nix` is reading it, that's a convenient time for an eval error.) Of all the places we could silently disable behavior because of a refactoring elsewhere in NixOS, something security-related probably isn't the best.

One thing you could do to make the change more palatable is to add a helper function instead of adding `or false` and other guards everywhere. For example, something like `optionalEnable config.services.homed` instead of `config.services.homed.enable ? false`. My thinking is that for any future maintainer, it will be hard to tell which attributes have a default because of this workaround versus which have a default because it's actually semantically valid for those attributes to be missing. Using a helper would make it explicit so that at some future time when it is no longer needed, the helper can easily be removed.

If there is wide consensus that this is the right approach for loosening module dependencies in NixOS generally, then I will reconsider.
