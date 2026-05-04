From: "bittner" <bittner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bluetooth: add "auto" option to powerOnBoot for persisting power state
Date: Mon, 04 May 2026 09:28:43 +0000
Message-ID: <506168.c4369835169@nixpkgs.nixlore.dev>
In-Reply-To: <506168@nixpkgs.nixlore.dev>
References: <506168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506168#issuecomment-4369835169
X-GitHub-Login: bittner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry, I figured out that the solution now has other problems (e.g. doesn't allow to turn bluetooth back on).

With all the back-and-forth I did some more research and asked an LLM for help.

## Why is it so difficult to simply turn bluetooth off, reliably?

Because Linux's bluetooth stack has no single source of truth for "off." There are at least four layers that each have their own on/off, and they don't synchronize:

1. rfkill (kernel radio switch) — the only true off
2. HCI (kernel controller state) — bluez can flip this
3. bluez Powered (D-Bus property) — clients can flip it
4. Platform drivers (thinkpad_acpi) — own their own rfkill, can reset at boot

Bluez was designed around `AutoEnable=true` meaning "user wants on." There is no symmetric `AutoEnable=false` semantics for "user wants off, defend it." Off is just absence-of-on. Anyone with D-Bus access can flip Powered to true and bluez complies — the daemon has no concept of user intent to refuse them.

And no actor owns the abstraction. Bluez's view, GNOME's view, WirePlumber's view, the kernel's view, and systemd-rfkill's saved view all coexist. Each was added independently, none replaced the others.

## Where to go from here?

So "off reliably" requires us to be the thing that says no — by sitting at the rfkill layer (the only chokepoint clients can't bypass without root) and reverting any drift by watching `Powered=false` signals, running an idempotent `rfkill block` on each one.

I'm a bit worried, too, that for turning off bluetooth reliably we should need a service monitoring the state of a single bit, wasting a lot of RAM. And while we can bring that down to 3-4 MB of memory usage, I won't like it better. But is there an alternative that works?
