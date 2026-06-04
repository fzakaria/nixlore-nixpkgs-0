From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] systemd: add readme
Date: Thu, 04 Jun 2026 09:42:33 +0000
Message-ID: <527771.rc3355001014@nixpkgs.nixlore.dev>
In-Reply-To: <527771.rc3354221341@nixpkgs.nixlore.dev>
References: <527771@nixpkgs.nixlore.dev> <527771.rc3354221341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527771#discussion_r3355001014
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/systemd/README.md b/pkgs/os-specific/linux/systemd/README.md
> @@ -0,0 +1,83 @@
> [...]
> +git checkout master
> +git worktree add ../systemd-changes systemd-changes
> +```
> +
> +4. Apply this patch to your master checkout of Nixpkgs so that all tests use
> +   the systemd package from the newly created worktree. This allows you to only
> +   rebuild the systemd package itself without having to build all the other
> +   packages that depend on systemd.

It's not feasible for (any?) maintainer to actually run the tests on staging, there are way too many rebuilds. I generally agree with your assessment, but I don't agree with this statement:

> Suggesting this approach universally may do more harm than good...

It's a tradeoff between certainty and the actual ability to run the tests. This way at least we have much better certainty that a change is good vs. just vibing (which is how we have done it this far). Thus, I believe this is a significant improvement over the status quo. It has also served me well in practice, already catching bugs upstream in multiple iterations. I would certainly not have been able to do this if I tried to build the tests on staging. This will get only more important with the faster release cadence of systemd.

> Imagine the following scenario: systemd makes udev rule checking more strict, but systemdMinimal is never changed, meaning now-broken udev rules that may be present on a default system would still pass udevCheckHook but fail if built with the correct systemd properly.

This would be addressed by the first quality gate: the entire systemd derivation (incl. systemdMinimal) needs to be built on staging.

> Packages linking against systemd (e.g. systemd varlink stuff pulling systemdLibs, or things that depend on systemd CLI tools) would also be built aginst a different systemd than the running version. This ideally shouldn't cause issues (i believe other distros don't always rebuild the world on systemd update), but i wouldn't want to bet on that either.

This is basically the only danger that is left with this approach. And IMO it's a risk worth taking to be able to test changes to systemd well.
