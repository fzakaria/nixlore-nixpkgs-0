From: "knightfemale" <knightfemale@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/rustdesk: init module
Date: Mon, 07 Dec 2026 01:37:46 +0000
Message-ID: <598289.rc4820002374@nixpkgs.nixlore.dev>
In-Reply-To: <598289.rc4818118618@nixpkgs.nixlore.dev>
References: <598289@nixpkgs.nixlore.dev> <598289.rc4818118618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598289#discussion_r4820002374
X-GitHub-Login: knightfemale
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/rustdesk.nix b/nixos/modules/programs/rustdesk.nix
> @@ -0,0 +1,116 @@
> [...]
> +
> +    hardware.uinput.enable = lib.mkIf cfg.uinput.enable true;
> +
> +    environment.sessionVariables = lib.mkIf cfg.gstreamer.enable {
> +      GST_PLUGIN_SYSTEM_PATH_1_0 = lib.mkDefault gstreamerPluginPath;
> +    };
> +
> +    systemd.services.rustdesk = {

We mirror the parts that matter: Type=simple, ExecStart, KillMode=mixed, TimeoutStopSec=30, User=root, LimitNOFILE=100000, and both latency environment variables. The remaining differences are deliberate:

- ExecStop=pkill -f "rustdesk --" also matches the user's rustdesk --tray GUI and kills it on every service restart. The service already kills its --server children when it exits (the SIGTERM handler ends the polling loop), and KillMode=mixed covers leftovers.
- PIDFile= is only meaningful for Type=forking; with Type=simple systemd ignores it.
- Requires=network.target — network.target is a passive target, so after = [ "network.target" ] is the correct form.
- After=systemd-user-sessions.service — the service discovers sessions through logind itself; adding it would only delay startup. Happy to add it if you prefer to stay close to upstream.
- Restart=on-failure + RestartSec=5 is ours: without it a crashed host service stays down until reboot.

PrivateTmp=false is explicit because the service and the per-user server exchange IPC sockets under /tmp/rustdesk-*.
