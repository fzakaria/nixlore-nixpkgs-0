From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/test-driver: prevent VNC workers from restarting containers
Date: Mon, 26 Oct 2026 03:00:55 +0000
Message-ID: <578580.c6407244330@nixpkgs.nixlore.dev>
In-Reply-To: <578580@nixpkgs.nixlore.dev>
References: <578580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578580#issuecomment-6407244330
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> So to make sure I have the right context: this can only happen if the nspawn instance terminates right after startup, no?

No, there are other paths to execute(), for example from wait_ready() and _stop() in `nspawn_display.py`.

They already do the `if container_running(): execute()` dance, but it's racy (see below).

> can't we check for the nspawn instance being up and otherwise stop the VNC worker / not start them at all?

VNC worker is already started after its instance is "up" (though before it's "fully booted into X11"). It's running in a thread, and it can outlive its (supposed) instance. At any point, the instance can be shutdown, machine.process can become None, and a execute() call can trigger a new container start.

We could probably explore careful rearrangement of stop calls such that VNC's execute() never occurs when machine.process is None, but it seems easier to take this whole capability away from the VNC worker and only let it interact with "the instance that you are married to".

> this seems like an oddly cut abstraction, execute/success/wait_for_x, but w/o starting the instance and I'd be interested in exploring if we truly need that.

I'm open to alternatives. One would involve some kind of a lock (locks?) spread over the existing class methods, guarding anything that can potentially start a new instance. This could technically work, but it would probably spread the same NspawnMachine / NspawnProcess boundary over machine's existing methods.
