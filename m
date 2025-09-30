From: "beviu" <beviu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/system/switch: can't switch system using root account after #442756
Date: Tue, 30 Sep 2025 13:50:00 +0000
Message-ID: <447360.c3352278184@nixpkgs.nixlore.dev>
In-Reply-To: <447360@nixpkgs.nixlore.dev>
References: <447360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/447360#issuecomment-3352278184
X-GitHub-Login: beviu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think that #442756 needs to be reverted, but maybe still increase the timeout for the `Reexecute` method call to fix the original error.

Explanation
I have an idea of what could be happening:
- switch-to-configuration-ng spawns the "per-user" switch-to-configuration-ng (the one that does `do_user_switch`).
- That "per-user" switch-to-configuration-ng instance connects to the D-Bus session bus, but the bus is not up yet.
- The D-Bus session bus is configured to use systemd socket activation. The systemd user manager is starting it: this is the `Starting D-Bus User Message Bus...` message.
- The D-Bus session bus finishes starting. At this point, only switch-to-configuration-ng is connected to it. Systemd is not connected yet because it waits for a ready notification from the D-Bus session bus.
- switch-to-configuration-ng starts listening for a `NameOwnerChanged` signal with the `org.freedesktop.systemd1` bus name.
- Systemd is notified that the D-Bus session bus is ready, so it connects to it and acquires the name `org.freedesktop.systemd1`, which triggers the `NameOwnerChanged` signal that we listen to.
- switch-to-configuration-ng marks systemd as reexecuted, but it's _not started reexecuting yet_.
- Then switch-to-configuration-ng tells systemd to reexecute.
- The loop here is never entered: https://github.com/NixOS/nixpkgs/blob/ec481667d737b1b366ac55d72ec09d101d842533/pkgs/by-name/sw/switch-to-configuration-ng/src/src/main.rs#L989
- switch-to-configuration-ng asks systemd to restart a unit but that fails because systemd is reexecuting and the method call is sent to the old deamon.

On a systems where the D-Bus session bus was already running (such as mine as seen in the logs above), then this issue would not happen.

The idea with #442756 was to:
1. Remove the timeout for the `Reexecute` method call because it would fail in a non-obvious way when systemd took too much time to execute, and that could happen when there are many .mount units.
2. While we're at it, use the `NameOwnerChanged` signal to determine when systemd is done reexecuting before we proceed with the other systemd calls, instead of waiting for the `Reexecute` method call to error.

But in fact, it seems like 2. is not a good idea. Waiting for the `NameOwnerChanged` signal has the disadvantage of not letting us know if it is due to our `Reexecute` method call or someone else's, or even just systemd that's just connected to the D-Bus in between as is the case here.

Sorry.
