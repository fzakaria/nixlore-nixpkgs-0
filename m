From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] systemd: drop most patches
Date: Wed, 11 Feb 2026 23:28:52 +0000
Message-ID: <488508.rc2796053072@nixpkgs.nixlore.dev>
In-Reply-To: <488508.rc2781791855@nixpkgs.nixlore.dev>
References: <488508@nixpkgs.nixlore.dev> <488508.rc2781791855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488508#discussion_r2796053072
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/systemd/0006-hostnamed-localed-timedated-disable-methods-that-cha.patch b/pkgs/os-specific/linux/systemd/0006-hostnamed-localed-timedated-disable-methods-that-cha.patch
> @@ -1,105 +0,0 @@
> -From 0000000000000000000000000000000000000000 Mon Sep 17 00:00:00 2001

@nikstur Can you explain how those people using this functionality deal with the fact that the next system activation will undo their manual changes? Do they use the mutable etc overlay so that the next system activation *doesn't* undo it (since the change will be in the upper layer dir)? Does that actually work reliably?

I think @lheckemann is validly concerned about the use case where a manual imperative command sets one state, but that state is reset on every system activation. It's true we have other scenarios where exactly that sort of problem can happen, but that doesn't mean that's a good thing. Generally it makes sense to me that ownership over one of these files belongs to *either* the declarative configuration *or* the imperative mechanism, and not both. That doesn't mean NixOS has to pick one. We can have options that control whether something is controlled with declarative NixOS configuration or imperatively (`mutableUsers` is kind of an overly-hybrid version of this), but the point is that it's best if both are not in effect at the same time.

All that said, custom systemd patches are obviously *not* a good way to do this, especially since currently they simply disable the imperative way. It's not clear to me that there *is* a good way in general though. A few ideas off the top of my head:

- Disable the dbus APIs for the systemd features we want to disable. I'm no dbus expert but this seems like something that should be possible without patching or even invasive packaging.
- Bind mount the specific etc files that we don't want modified, like a mini etc-overlay. Pollutes the mount table, which is slightly annoying.
- Instead of symlinking files we don't want modified, we could make them regular files with the immutable attr set, so that systemd will fail to write to, unlink, or rename them. Implies more costly etc update operations though. Could even do this atomically for the mutable etc overlay by marking files in the metadata image of the overlay as immutable, but that doesn't help when the user activates a config with a new etc file that had already been written in the upper dir unless we go searching for and deleting such upper files (obviously readonly etc overlay doesn't have the problem to begin with but the premise of the problem implies mutable etc).

Anyway, all I'm trying to say here is that the best outcome would be "both", er, well, "either". That said, I'm very unsure that doing so if feasible enough to fit into this PR. If not, I'm inclined to say we drop the restrictive behavior, partly because that restrictive behavior involves systemd patching, but also because it makes other use cases more impossible.
