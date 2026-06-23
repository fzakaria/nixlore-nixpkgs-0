From: "satoqz" <satoqz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: openbao: declarative plugin does not work well with NixOS
Date: Tue, 23 Jun 2026 13:33:56 +0000
Message-ID: <513847.c4779764662@nixpkgs.nixlore.dev>
In-Reply-To: <513847@nixpkgs.nixlore.dev>
References: <513847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/513847#issuecomment-4779764662
X-GitHub-Login: satoqz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The entire plugin system is overly complicated due to the upgrade process requiring access to the old plugin and the new plugin in order to complete the upgrade.

Kind of. https://openbao.org/docs/upgrading/plugins describes the zero-downtime upgrade path that assumes you are currently running an instance with the old version in use.

Perhaps most notably, you don't need _both_ plugin binaries to be available in the plugin directory at upgrade time. Once the old version is running in memory, you can technically swap out the binary at the underlying file path for the new version, register it (via API or config file), and point mounts at the new version.

I don't think you can currently change/reload the plugin directory path itself at runtime, but we could probably change that upstream so you can atomically swap the entire thing to a new Nix-built plugin bundle?

Additionally, suppose you don't care much about zero-downtime upgrades, you can just kill OpenBao, update your config, restart, use `bao secrets tune` to tell mounts about the upgrade, then `bao plugin reload`. If mounts can't find the desired plugin version at startup, they'll start as unavailable and wait for you to fix it as described.

(For anyone reading this later, the above is exactly the path you'll want to take for Auto Unseal plugins with OpenBao v2.6+. They won't upgrade live, yet, so just replace & restart.)

> Alternatively, but this is more complicated, if there was some declarative way of configuring both the old plugin and the new plugin at the same time...

It might not be obvious, but you can! See on https://openbao.org/docs/configuration/plugins:

> *Blocks may share the same `type` and `name` but must have a different `version`. This allows for seamless upgrades of plugin versions.*

These also reload with SIGHUP. A good mental model (this is close to how it is implemented internally) is that updating the config file + SIGHUP is equal to applying the equivalent `bao plugin register` and `bao plugin deregister` API calls.

---

To summarize, what might work best right now if you must plan for upgrades to secret & auth plugins:

1. Create a plugin directory with a stable path, point OpenBao at that (feel free to open an issue on changing this path at runtime)
2. To upgrade, replace plugin binaries in that directory with the new ones and update the config file (You can entirely replace the old `plugin` block at this point), then send SIGHUP (I believe NixOS does this automatically)
3. Point mounts to the new version (`bao secrets tune` / `bao auth tune`), then reload the plugin (`bao plugin reload`) to apply that change.

Rollback/downgrade should work the same way, I think. Plugins of type `database` might need slightly different API calls to ultimately reload, get back to me if that needs confirmation.

Hope this helps? I had to re-familizarize myself with the process too, I agree it may be overcomplicated. I particularly don't like step 3), I wonder if we could have a configuration knob in OpenBao to automatically do upgrades on process restart when the older plugin isn't registered anymore.
