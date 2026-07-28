From: "samiser" <samiser@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/noctalia-greeter: init
Date: Tue, 28 Jul 2026 20:25:50 +0000
Message-ID: <540530.rc3668934037@nixpkgs.nixlore.dev>
In-Reply-To: <540530.rc3668403135@nixpkgs.nixlore.dev>
References: <540530@nixpkgs.nixlore.dev> <540530.rc3668403135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540530#discussion_r3668934037
X-GitHub-Login: samiser
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/noctalia-greeter.nix b/nixos/modules/programs/noctalia-greeter.nix
> @@ -0,0 +1,94 @@
> [...]
> +
> +      systemd.tmpfiles.settings."10-noctalia-greeter" = {
> +        "/var/lib/noctalia-greeter".d = {
> +          inherit user group;
> +          mode = "0750";
> +        };
> +
> +        "/var/lib/noctalia-greeter/greeter.toml".C = {

it's also used in this case for syncing with noctalia:
> You may be prompted for admin credentials (pkexec / run0, or [shell.greeter_sync].privilege_command). Enable Settings → Security → Auto-Sync Greeter to sync automatically after wallpaper, theme/color, or shell font changes (debounced). After syncing, log out or restart greetd to see the changes on the login screen.

> The greeter adds a Synced color scheme when sync data is present. Session and scheme choices you make on the login screen are remembered in /var/lib/noctalia-greeter/greeter.toml.

but tbh i think you're right and it would be fine to just clobber it on rebuild rather than rebuilding doing nothing, i think that would probably be more expected and it means we dont have to change it when they fix it upstream. lets do it! i think documenting specifically what is being clobbered would be good (session and sync'd config)
