From: "jimklimov" <jimklimov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nut: configure the user and group nut should be built with
Date: Tue, 11 Nov 2025 07:13:54 +0000
Message-ID: <460445.c3515295705@nixpkgs.nixlore.dev>
In-Reply-To: <460445@nixpkgs.nixlore.dev>
References: <460445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460445#issuecomment-3515295705
X-GitHub-Login: jimklimov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that with systemd services comes a little "caveat emptor" case: most daemons are probably okay to start as the unprivileged user/group right away (as long as devfs and config/socket file permissions fit) instead of starting as `root` and having them drop privileges to configured or built-in choice of the account.

One likely exception may be `upsmon` which needs a forked-off piece that runs as `root` so it can initiate OS shutdown. Probably same effect can be achieved by sufficiently configured non-root account and a `SHUTDOWNCMD` which would `sudo` or otherwise elevate privileges to begin the shutdown (and be allowed to do so).

One more thing to note is there's also generally a matter of power-race condition avoidance, when your servers began to shut down and then wall power returns, and the UPS cheerfully carries on giving power to the deadly quiet load. So servers stay halted "forever".

One way around this is to power-cycle the UPS (or command it to turn off and return when wall power appears, and maybe some safe charge got accumulated) always, as a finishing touch of an emergency shutdown after all powered systems are known to be in a safe state (client `upsmon`'s logged out of the NUT data server). This is usually done by ways similar to https://github.com/networkupstools/nut/blob/master/scripts/systemd/nutshutdown.in logic (which may be a systemd shutdown hook, likely a fit for NixOS as well): after the services (including NUT) were killed off and FS maybe remounted read-only, the script is called to see if the current shutdown is because of a power event (a `killpower` file was made), and in such a case it commands the UPS to power-cycle or similar... depending on what the actual UPS is built for and able to do (not everyone supports the whole range of commands). The fallback behavior here is for all NUT-managed systems to not power themselves off, but wait "sufficiently long" (more than batteries can provide) in this script, and `reboot` themselves. This way either the power gets lost and UPS restarts the machines, or the UPS never power-cycles because e.g. wall power is back so it refuses to, and the OSes restart the machines after that long sleep. Either way, hands-off uptime of computers is ensured.

Other ways are technically possible (e.g. command the UPS "power-cycle in 5 minutes from now , no matter what" as part of shutdown scripts while NUT drivers and other daemons are running), but are hardware-dependent to say the least (so likely would use a site-specific solution that a generic OS distribution can not pre-ship for everyone).
