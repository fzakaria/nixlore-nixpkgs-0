From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/syncthing: fix defaults config and use PATCH for settings
Date: Thu, 11 Jun 2026 10:39:18 +0000
Message-ID: <529449.c4679674913@nixpkgs.nixlore.dev>
In-Reply-To: <529449@nixpkgs.nixlore.dev>
References: <529449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529449#issuecomment-4679674913
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > A general comment regarding the `PUT` v.s `PATCH` curl arguments:
> > The NixOS module's default behavior is designed such that Nix settings override settings one might set in the GUI imperatively. For folders & devices we have `services.syncthing.override{Folders,Devices}`, that allows to disable that, but I'm not sure I'd like to add a setting that will allow imperative general settings. That would miss the whole point of the NixOS module don't you think?
> 
> If PUT was used on the gui object for example, it will delete the existing API key, unless its been hardcoded in your nix config. PATCH is not destructive to existing state, and still allows us to be declarative.

Hmm I understand. But still, it is a bit problematic to use `PATCH` as that will allow all the settings that are not declared in Nix to be set to a value which is not the default, and that value will persist after startups... I'm not totally against this change, but it is breaking, and should come in a separate commit, with a post in [this discourse thread](https://discourse.nixos.org/t/breaking-changes-announcement-for-unstable/17574/) (after the PR is merged), and along with a release notes line.
