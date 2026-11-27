From: "bittner" <bittner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bluetooth: add "auto" option to powerOnBoot for persisting power state
Date: Fri, 27 Nov 2026 22:34:01 +0000
Message-ID: <506168.c7229435034@nixpkgs.nixlore.dev>
In-Reply-To: <506168@nixpkgs.nixlore.dev>
References: <506168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506168#issuecomment-7229435034
X-GitHub-Login: bittner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Quick update, and an answer to @rnhmjoj's question.

It looks like the problem that made this so hard is gone on my machine. Bluetooth has been staying off after boot for a while now; the only change I can place at the right time and layer is a BIOS update in late September (ThinkPad X1 Yoga Gen 8, BIOS 1.43), but I haven't confirmed it's the cause. As far as I can tell, nothing changed on the software side: bluez, PipeWire, WirePlumber and GNOME handle the adapter's power the same way as before.

A few things I learned, which correct what I wrote earlier:

- WirePlumber and PipeWire never switch the adapter on; they only read its state. They weren't the cause.
- On this ThinkPad, blocking `tpacpi_bluetooth_sw` makes the adapter disappear completely. When it comes back, bluez treats it as a new adapter and respects `AutoEnable=false`.
- bluez only powers an adapter on by itself when that same adapter's own rfkill block is lifted.

So most likely something below the OS was turning Bluetooth back on, and none of the extra machinery is needed. The idea behind this PR still stands, though: `powerOnBoot` would be easier to understand with an `"auto"` value that restores the state the user left, and that could become the default later. I'll go back to the simple version, a snapshot at shutdown and a restore at boot, and test it again across a few reboots.
